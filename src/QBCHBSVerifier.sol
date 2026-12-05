// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

import {IQBCVerifier, IQBCStatefulVerifier} from "./IQBCVerifier.sol";

/// @title QBCHBSVerifier
/// @notice QBC-HBS v2: original experimental stateful hash-based signature
///         verifier designed for this prototype from first principles.
/// @dev Construction: each one-time leaf holds 67 Keccak-256 hash chains.
///      A randomized, context-bound message hash is split into 64 nibbles
///      plus a 3-nibble checksum of the complements; signing reveals each
///      chain value at the position named by its nibble, and verification
///      hashes forward to the committed chain ends. Every chain step
///      binds the key identifier, tree height, leaf index, chain index,
///      and step index (the LMS I||q||i||j pattern, without claiming to
///      be LMS), and leaf/node hashes bind the key identifier and height
///      too. The key identifier is independent random data generated with
///      the seed, not derived from it. Leaf commitments sit under a
///      Merkle root, which is the public key together with the tree
///      height and key identifier. Each leaf index may be used exactly
///      once; QBCVault persists a high-water mark and accepts gaps from
///      burned leaves.
///      This is an experimental construction based on hash preimage
///      resistance. It is not a standardized or audited algorithm, is not
///      proven quantum-proof forever, and must not secure real funds
///      without independent cryptanalysis and audit.
contract QBCHBSVerifier is IQBCVerifier, IQBCStatefulVerifier {
    uint256 internal constant CHAIN_COUNT = 67;
    uint256 internal constant CHAIN_STEPS = 15;
    uint256 internal constant MAX_HEIGHT = 16;
    uint8 internal constant PUBLIC_KEY_VERSION = 2;
    uint256 internal constant PUBLIC_KEY_LENGTH = 128;

    bytes32 public immutable override algorithmId;
    uint32 public immutable override version;

    constructor() {
        algorithmId = keccak256("QBC-HBS-V2");
        version = 3;
    }

    function isStateful() external pure override returns (bool) {
        return true;
    }

    function leafCount(bytes calldata publicKey) external pure override returns (uint256) {
        (uint8 height,,) = _parsePublicKey(publicKey);
        return uint256(1) << height;
    }

    function signatureLeafIndex(bytes calldata signature) external pure override returns (uint256) {
        if (signature.length < 32) revert InvalidSignatureEncoding();
        return abi.decode(signature[:32], (uint256));
    }

    function verify(bytes calldata publicKey, bytes32 intentHash, bytes calldata signature)
        external
        pure
        override
        returns (bool)
    {
        (bool ok, uint8 height, bytes32 keyIdentifier, bytes32 root) = _tryParsePublicKey(publicKey);
        if (!ok) return false;
        uint256 headWords = 1 + 1 + CHAIN_COUNT + 1;
        if (signature.length != (headWords + 1 + height) * 32) return false;
        // Require the canonical ABI offset and path length, checked as
        // raw words so non-canonical encodings return false instead of
        // reverting inside abi.decode.
        if (abi.decode(signature[(headWords - 1) * 32:headWords * 32], (uint256)) != headWords * 32) {
            return false;
        }
        if (abi.decode(signature[headWords * 32:(headWords + 1) * 32], (uint256)) != height) {
            return false;
        }
        return _verifySignature(keyIdentifier, height, root, intentHash, signature);
    }

    function _verifySignature(
        bytes32 keyIdentifier,
        uint8 height,
        bytes32 root,
        bytes32 intentHash,
        bytes calldata signature
    ) internal pure returns (bool) {
        (uint256 leafIndex, bytes32 randomizer, bytes32[67] memory revealed, bytes32[] memory path) =
            abi.decode(signature, (uint256, bytes32, bytes32[67], bytes32[]));
        if (leafIndex >= (uint256(1) << height) || path.length != height) return false;
        bytes32 node = _leafNode(keyIdentifier, height, leafIndex, randomizer, intentHash, revealed);
        uint256 position = leafIndex;
        for (uint256 level = 0; level < path.length; level++) {
            uint32 leftPosition = uint32(position & ~uint256(1));
            node = position % 2 == 0
                ? _nodeHash(keyIdentifier, height, uint8(level), leftPosition, node, path[level])
                : _nodeHash(keyIdentifier, height, uint8(level), leftPosition, path[level], node);
            position /= 2;
        }
        return node == root;
    }

    /// @dev Complete every chain from its revealed value and hash the
    ///      chain ends into the leaf commitment.
    function _leafNode(
        bytes32 keyIdentifier,
        uint8 height,
        uint256 leafIndex,
        bytes32 randomizer,
        bytes32 intentHash,
        bytes32[67] memory revealed
    ) internal pure returns (bytes32) {
        bytes32 messageHash = keccak256(
            abi.encodePacked(
                "QBC_HBS_MESG_V2", keyIdentifier, height, uint32(leafIndex), randomizer, intentHash
            )
        );
        uint8[67] memory digits = _digits(messageHash);
        bytes32[67] memory ends;
        for (uint256 i = 0; i < CHAIN_COUNT; i++) {
            ends[i] = _advance(
                keyIdentifier,
                height,
                uint32(leafIndex),
                uint16(i),
                revealed[i],
                digits[i],
                CHAIN_STEPS - digits[i]
            );
        }
        return keccak256(
            abi.encodePacked("QBC_HBS_LEAF_V2", keyIdentifier, height, uint32(leafIndex), ends)
        );
    }

    error InvalidPublicKey();
    error InvalidSignatureEncoding();

    function _parsePublicKey(bytes calldata publicKey)
        internal
        pure
        returns (uint8 height, bytes32 keyIdentifier, bytes32 root)
    {
        (bool ok, uint8 parsedHeight, bytes32 parsedKeyIdentifier, bytes32 parsedRoot) =
            _tryParsePublicKey(publicKey);
        if (!ok) revert InvalidPublicKey();
        return (parsedHeight, parsedKeyIdentifier, parsedRoot);
    }

    function _tryParsePublicKey(bytes calldata publicKey)
        internal
        pure
        returns (bool ok, uint8 height, bytes32 keyIdentifier, bytes32 root)
    {
        if (publicKey.length != PUBLIC_KEY_LENGTH) return (false, 0, bytes32(0), bytes32(0));
        // Version and height words must be canonical uint8 encodings;
        // check raw words first so abi.decode cannot revert.
        if (
            abi.decode(publicKey[0:32], (uint256)) > 255
                || abi.decode(publicKey[32:64], (uint256)) > 255
        ) return (false, 0, bytes32(0), bytes32(0));
        (uint8 keyVersion, uint8 parsedHeight, bytes32 parsedKeyIdentifier, bytes32 parsedRoot) =
            abi.decode(publicKey, (uint8, uint8, bytes32, bytes32));
        if (keyVersion != PUBLIC_KEY_VERSION || parsedHeight == 0 || parsedHeight > MAX_HEIGHT) {
            return (false, 0, bytes32(0), bytes32(0));
        }
        return (true, parsedHeight, parsedKeyIdentifier, parsedRoot);
    }

    function _digits(bytes32 digest) internal pure returns (uint8[67] memory digits) {
        uint256 checksum = 0;
        for (uint256 i = 0; i < 32; i++) {
            uint8 byteValue = uint8(digest[i]);
            digits[2 * i] = byteValue >> 4;
            digits[2 * i + 1] = byteValue & 0x0f;
            checksum += (CHAIN_STEPS - digits[2 * i]) + (CHAIN_STEPS - digits[2 * i + 1]);
        }
        digits[64] = uint8((checksum >> 8) & 0x0f);
        digits[65] = uint8((checksum >> 4) & 0x0f);
        digits[66] = uint8(checksum & 0x0f);
    }

    /// @dev One chain step binds key identifier, height, leaf, chain,
    ///      and step index, mirroring the LMS I||q||i||j pattern.
    ///      `startStep` is the position of `value` in its chain
    ///      (0 = chain start).
    function _advance(
        bytes32 keyIdentifier,
        uint8 height,
        uint32 leafIndex,
        uint16 chainIndex,
        bytes32 value,
        uint256 startStep,
        uint256 steps
    ) internal pure returns (bytes32) {
        for (uint256 step = startStep; step < startStep + steps; step++) {
            value = keccak256(
                abi.encodePacked(
                    "QBC_HBS_CHAIN_V2",
                    keyIdentifier,
                    height,
                    leafIndex,
                    chainIndex,
                    uint8(step),
                    value
                )
            );
        }
        return value;
    }

    /// @dev Merkle node hash binding the key, tree height, level (0 =
    ///      leaf pairs), and the left node's position at that level.
    function _nodeHash(
        bytes32 keyIdentifier,
        uint8 height,
        uint8 level,
        uint32 position,
        bytes32 left,
        bytes32 right
    ) internal pure returns (bytes32) {
        return keccak256(
            abi.encodePacked(
                "QBC_HBS_NODE_V2", keyIdentifier, height, level, position, left, right
            )
        );
    }
}

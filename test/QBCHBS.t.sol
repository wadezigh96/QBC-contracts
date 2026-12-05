// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

import {QBCVault} from "../src/QBCVault.sol";
import {QBCHBSVerifier} from "../src/QBCHBSVerifier.sol";

interface VmHBS {
    function warp(uint256) external;
    function deal(address, uint256) external;
    function expectRevert(bytes4) external;
    function chainId(uint256) external;
}

/// @notice QBC-HBS v2 tests. The embedded vector was produced by the Python
///         client (seed 0x00..0x1f, identifier 0x20..0x3f, height 2,
///         randomizer 0xa0..0xbf, digest keccak256("qbc-v2-golden-intent"))
///         and is also asserted in the Rust client tests.
contract QBCHBSTest {
    VmHBS internal constant vm = VmHBS(address(uint160(uint256(keccak256("hevm cheat code")))));
    bytes32 internal constant GOLDEN_DIGEST = bytes32(0xd12e6fa7b7a09f3b0eb519a46bf0d27cc7b531e25569619e6c1e9b340eadb09b);
    bytes internal constant GOLDEN_PUBLIC_KEY = hex"00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f65e2fa34f1a9ffe7b4334e349057b72ad88c12c6052ee7cb4d8dfa2070df53e2";
    bytes internal constant GOLDEN_SIGNATURE = hex"0000000000000000000000000000000000000000000000000000000000000000a0a1a2a3a4a5a6a7a8a9aaabacadaeafb0b1b2b3b4b5b6b7b8b9babbbcbdbebf2f54219b365f32fe02493425be464043589b74e35065353754e5135635b0515357e6b3e831e8a6172c2ba83d8ae73c8d2b6b39e51192cce37b3c90b3a49c715a1f4b8c3e49ae23a37f542d55b510ebae71ec7425000d91b90966611f1512cb0d4cc07d76451599f486db906877bbf1c2cd426ab92cc0e612b8bfcbdbfe73e95827ba37e6ab71a22c912e3496f074a9878bd43b782d4b75e628e5545376b20e588cefcbf6c67b73ff89714394488f67f60e5c56b325aa3896515b90a58be534af8e518bd1a4e84fe789b5e6cd5f406e8d57102e70ec78b6ce641d46b281c376a0d858f4014958eb4df55c4ed4b26f7d8ca4297ef474561bf7a880f9e35b6dc6d80ef279ea55a8b70c636cba7b317cb55e25f69497cc7865d9b9205fdb2986ca33300c7cca3446bbb53c63ba88d271054a5ab68ea75751c1147b26113ef829d71f3bb0464618322b84990c4d501ef29f8fc5bab8910d0476af396bf4b78483c72686c212250206f5d7836af52fbe00dd8cad7abadf042d3af4787331ef189c816beb54c76936f73ad06e27f7db735c9a21bf2b274f9068ba3423ba9c04f23a13415690142d8d1c19f2c9aff671d19ac17be3b0bb8a5812c5969e22b87feff2ed429b308c6864b2955da4524e150673fd767639e80766f6e5c5d3704b6dca3885f763a3a1ee99eaade3384e52e738985adebd46da145ea5826ee0f6cce392bc992fb9cc93da2109bbfe162794e54a79f30c18144a754273d3f0aa74097a7f957ddbe65c8643edc672b35ea4d76299ba34f1d97bd7ebd5efe186ede03ae96e84692d20d9090ac57d65e8d7a720596a6a59d5f04538bc79096ebffa3979baf0eab46b6f9ea14eaedbf16f3f13ad9cfcb6453bf12110dcfb316d04ab7b8a8be50fba120376354129cdb763d447d4ca23994f78f82a420ad54f5b91d30022806ba9e2f133e06850a134c188680aa1233be65c663acfe47386e06d3d2b21998a45439aaeba3c2e557b32b5a66d6cbbfcdc3a18d3d8bc7d211db9d568c7bc46bebc4825f3a436dbccb02dda06e064611c99eeff361524c8b43352481fb0157c058564edf1a5eccea862a698121278b88e8f7b0db4990134f3eceba5cc10ce286e2d2dfa903b75ba67cc42c57bfa18ddf12ff474cc36cee27ff9426d5ceaf420b8bb31da7aa1059a930df198b03dcb5476a95d1843b70107530cacd74c57a6f62f825254bda6727192c0967556fc6c8e23dea7e4adb6736bbda85f50e173cd2d7eb3df854a6f45eb937ac29e6d6c3a3b81045590812d5e88169bee407d18fdb1d9fceb2b19574b9eb35f64603ac9efdf9633a246a9f7ac04adcd06dcbe2b40b6dc53d76e4dc4044c6e49f79ce20ba70a93501ca20c8a36d85b945899cdfe2981285a5263d4ec1027321182e56cdd2cd49117bb9d62cde7397bccaa49b503efdfa3f964becda16ef1a58d9650f00b062f810cd4ca919e81eac7f89960aeb68863aabaebeb157eb6d9d39923222c8aadab38475bd64284e53d922e73954db626a7ed75c1c5c2e9e4212e3a19fd37a9581d62d6cde9e16666f5d086f0741604b68793a8712a3a194adc780c6de152104c2788823584f492267fac384db4a9cda5fbc4849e4adc7e898637e4f2ea4a77b55441b6001a936f74d94d962ed29ca8bb586041497d7ea5a5668cbde264356000dc4aefa158614bc373040bbc343d229b66c00f662a106ba859325bc0c99cd78f37ce414ba543cc83f65b536d489beb35ab8c7b40aeedabfa2a32048bad04bb37455041a64ced80b5077f51e35bd1fdb3a2599127eb623993131888f43d95e2281acd37c6c3d14b656c3d097d34989980aff88501d2d6f43523cb3927520263bac46bb5760c0902ad55eef39abb5840026090099923465ea30c795b6bc1ba27aad44d7a200faad856127fbf9198da4f13405d5bd84916c5940108d88fa7e667d427857c7662a660241863e10adeb8e0e07c986e371f3bbcb6242bb400bb05016a20f2e55abb597eb3c18eb93788e4c9a2290b276695dc7a8f7f1231c992aa2c98353c93799b4604149b3f5a6cef52c994e06a39cb24c2548669f3ad2e94049a633109fb59ca70f2460be9921b875ed2deaed4e18450847030e6b7a4f2a984c9425791f6552a86ae5b503b2bf52527026711fc58d083f47932ced35bc2022026d0bc66cd2b8aa206090d7c27378cb33c6e9d643be7c3b7c716ee27e9fe1c07e3c843f6f652949e77ff778e91dd0a66247d033a1aecefe2fb12400d9ac21845382b8645c24477a25ad511c27806c1167b82a39369554bd79e64840625aea154a3a08f43d7a44cc243a9c638ce278637b2a3f58555aea93484d474bcc83851f1f3bb956f662cd0dd3c1ee5c12bc0a33f627af0d3c93fcad03ade494f51061bec0d84a7ddaf58844d8e6463345a5addfdddce8d2528d26c3bb9554a55bf0487a1724d11d40d42b6db6f11418e5e48fdfe7c9a8bf28e862d6d814aeec1793dd2b95ab7b195757d005978fbfa1c936b5899177db4b38f48959e0770d717524f84a8d005814e944e38f5680cd71313bbd5ee203452dac0c8fc4ee17fd853dbdbc0a3d697f3637902be5343a88ba0bd65632211b284ab4d4bf412d5fe2cbbc272c1fc30ca0cf78266731a257bad5724ce0256d12fb49d5e3b13419adf128176f3adf782ff359f87f1a7702faca5f9b6ad5065f8107682e6113bacb2671414d5e82e58d77086c47e5430f8732d41454cc850e5135d9adf7ecd643b903bc02561e2789a6cbd09ef63f59147697cb2462c5fa253770e54fa980735a2235af4d4ea864aa7d7e2ad9f064e0caf48e30cf9fc4fa2ed346ac65bb5db50c3c3c22f22e9a9a9082598fba914e76aece0629978fabacac35bb252c0c8d2103abc025ed56a940661dea8d201f9ba521f04d95c7a829755b63e62f259a4596570747be74ab1d526b9cf389b6e7efc9e053d1e56fe74431ab1796c6592d4ad8c6c66f1f36596812a32e38b3a5c6718d40411888764d5cfeebbd653b96f0fc73a7a00000000000000000000000000000000000000000000000000000000000008c000000000000000000000000000000000000000000000000000000000000000021f64ba0fc677bd40766769c8293e986a4ee929497d4a4fe3a5f51c871680dd6985b5da5d51e10d7015a0a6e97ce77bc3b12153a4375d79102eefa52dc79ac8a2";
    bytes internal constant OTHER_PUBLIC_KEY = hex"0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000211111111111111111111111111111111111111111111111111111111111111110975cce4961e27ace100729cab30d16c54fe96bf1a8a2bd692f89fb5b2d6c83f";

    QBCHBSVerifier internal verifier;

    function setUp() public {
        vm.chainId(97);
        vm.warp(1_000_000);
        verifier = new QBCHBSVerifier();
    }

    function test_VerifierAcceptsCrossLanguageVector() public view {
        assert(verifier.verify(GOLDEN_PUBLIC_KEY, GOLDEN_DIGEST, GOLDEN_SIGNATURE));
        assert(verifier.leafCount(GOLDEN_PUBLIC_KEY) == 4);
        assert(verifier.signatureLeafIndex(GOLDEN_SIGNATURE) == 0);
    }

    function test_VerifierRejectsTampering() public view {
        // Tampered digest
        assert(!verifier.verify(GOLDEN_PUBLIC_KEY, keccak256("tampered"), GOLDEN_SIGNATURE));
        // Wrong root
        assert(!verifier.verify(OTHER_PUBLIC_KEY, GOLDEN_DIGEST, GOLDEN_SIGNATURE));
        // Tampered key identifier (bound into every chain step)
        bytes memory badKeyId = GOLDEN_PUBLIC_KEY;
        badKeyId[64] = bytes1(uint8(badKeyId[64]) ^ 0xff);
        assert(!verifier.verify(badKeyId, GOLDEN_DIGEST, GOLDEN_SIGNATURE));
        // Old v0 96-byte public key format is rejected, not reinterpreted
        bytes memory oldFormat = abi.encode(
            uint8(0),
            uint8(2),
            bytes32(0x1b1b0e3afb60703c16a16dc6efa939a3b36b8cf94c5538dcc282bb8e75a72c38)
        );
        assert(!verifier.verify(oldFormat, GOLDEN_DIGEST, GOLDEN_SIGNATURE));
        // Tampered revealed chain value
        bytes memory badSig = GOLDEN_SIGNATURE;
        badSig[40] = bytes1(uint8(badSig[40]) ^ 0xff);
        assert(!verifier.verify(GOLDEN_PUBLIC_KEY, GOLDEN_DIGEST, badSig));
        // Tampered Merkle path (last byte)
        bytes memory badPath = GOLDEN_SIGNATURE;
        badPath[badPath.length - 1] = bytes1(uint8(badPath[badPath.length - 1]) ^ 0xff);
        assert(!verifier.verify(GOLDEN_PUBLIC_KEY, GOLDEN_DIGEST, badPath));
        // Wrong leaf index word
        bytes memory badIndex = GOLDEN_SIGNATURE;
        badIndex[31] = bytes1(uint8(1));
        assert(!verifier.verify(GOLDEN_PUBLIC_KEY, GOLDEN_DIGEST, badIndex));
    }

    // --- Vault integration with a Solidity-side test signer mirroring the
    //     client construction (height 2, 4 leaves). ---

    bytes32 internal constant SEED = bytes32(uint256(0x5eed));
    bytes32 internal constant KEY_ID = keccak256("hbs-root-1");
    address internal constant RECIPIENT = address(0xBEEF);

    bytes32 internal constant IDENTIFIER = keccak256("hbs-identifier-1");
    bytes32 internal constant RANDOMIZER = keccak256("hbs-randomizer-1");

    function _keyIdentifier() internal pure returns (bytes32) {
        return IDENTIFIER;
    }

    function _chainStart(uint32 leaf, uint16 chain) internal pure returns (bytes32) {
        return keccak256(
            abi.encodePacked("QBC_HBS_SECRET_V2", SEED, IDENTIFIER, uint8(2), leaf, chain)
        );
    }

    function _advance(uint32 leaf, uint16 chain, bytes32 value, uint256 startStep, uint256 steps)
        internal
        pure
        returns (bytes32)
    {
        for (uint256 step = startStep; step < startStep + steps; step++) {
            value = keccak256(
                abi.encodePacked(
                    "QBC_HBS_CHAIN_V2", _keyIdentifier(), uint8(2), leaf, chain, uint8(step), value
                )
            );
        }
        return value;
    }

    function _node(uint8 level, uint32 position, bytes32 left, bytes32 right)
        internal
        pure
        returns (bytes32)
    {
        return keccak256(
            abi.encodePacked(
                "QBC_HBS_NODE_V2", _keyIdentifier(), uint8(2), level, position, left, right
            )
        );
    }

    function _leaf(uint32 leaf) internal pure returns (bytes32) {
        bytes32[67] memory ends;
        for (uint16 chain = 0; chain < 67; chain++) {
            ends[chain] = _advance(leaf, chain, _chainStart(leaf, chain), 0, 15);
        }
        return keccak256(
            abi.encodePacked("QBC_HBS_LEAF_V2", _keyIdentifier(), uint8(2), leaf, ends)
        );
    }

    function _publicKey() internal pure returns (bytes memory) {
        bytes32 left = _node(0, 0, _leaf(0), _leaf(1));
        bytes32 right = _node(0, 2, _leaf(2), _leaf(3));
        bytes32 root = _node(1, 0, left, right);
        return abi.encode(uint8(2), uint8(2), _keyIdentifier(), root);
    }

    function _sign(bytes32 digest, uint32 leaf) internal pure returns (bytes memory) {
        bytes32 messageHash = keccak256(
            abi.encodePacked("QBC_HBS_MESG_V2", IDENTIFIER, uint8(2), leaf, RANDOMIZER, digest)
        );
        uint8[67] memory digits;
        uint256 checksum = 0;
        for (uint256 i = 0; i < 32; i++) {
            uint8 b = uint8(messageHash[i]);
            digits[2 * i] = b >> 4;
            digits[2 * i + 1] = b & 0x0f;
            checksum += (15 - digits[2 * i]) + (15 - digits[2 * i + 1]);
        }
        digits[64] = uint8((checksum >> 8) & 0x0f);
        digits[65] = uint8((checksum >> 4) & 0x0f);
        digits[66] = uint8(checksum & 0x0f);
        bytes32[67] memory revealed;
        for (uint16 chain = 0; chain < 67; chain++) {
            revealed[chain] = _advance(leaf, chain, _chainStart(leaf, chain), 0, digits[chain]);
        }
        bytes32[] memory path = new bytes32[](2);
        if (leaf == 0) {
            path[0] = _leaf(1);
            path[1] = _node(0, 2, _leaf(2), _leaf(3));
        } else if (leaf == 1) {
            path[0] = _leaf(0);
            path[1] = _node(0, 2, _leaf(2), _leaf(3));
        } else if (leaf == 2) {
            path[0] = _leaf(3);
            path[1] = _node(0, 0, _leaf(0), _leaf(1));
        } else {
            path[0] = _leaf(2);
            path[1] = _node(0, 0, _leaf(0), _leaf(1));
        }
        return abi.encode(uint256(leaf), RANDOMIZER, revealed, path);
    }

    function _deployVault() internal returns (QBCVault vault) {
        address[] memory guardians = new address[](1);
        guardians[0] = address(0x6001);
        vault = new QBCVault(
            address(verifier),
            verifier.algorithmId(),
            verifier.version(),
            KEY_ID,
            _publicKey(),
            guardians,
            1,
            1 days,
            2 days
        );
        vm.deal(address(vault), 10 ether);
    }

    function _withdrawIntent(QBCVault vault, uint256 nonce)
        internal
        view
        returns (QBCVault.Intent memory intent)
    {
        intent = QBCVault.Intent({
            chainId: block.chainid,
            vault: address(vault),
            action: QBCVault.Action.WithdrawNative,
            target: RECIPIENT,
            calldataHash: keccak256(""),
            token: address(0),
            amount: 1 ether,
            value: 1 ether,
            nonce: nonce,
            expiry: block.timestamp + 1 hours,
            algorithmId: verifier.algorithmId(),
            verifierVersion: verifier.version(),
            keyId: KEY_ID
        });
    }

    function test_VaultPersistsLeafIndexAndRejectsReuse() public {
        QBCVault vault = _deployVault();
        assert(vault.remainingLeaves(KEY_ID) == 4);

        // Correct leaf 0 succeeds and advances state
        QBCVault.Intent memory intent = _withdrawIntent(vault, 0);
        bytes memory sigLeaf0 = _sign(vault.intentHash(intent), 0);
        vault.executeIntent(intent, "", sigLeaf0);
        assert(RECIPIENT.balance == 1 ether);
        (,,,,,, uint256 nextLeaf, uint256 leafCount) = vault.rootKey(KEY_ID);
        assert(nextLeaf == 1 && leafCount == 4);
        assert(vault.remainingLeaves(KEY_ID) == 3);

        // Reuse: same leaf 0 signature on the next nonce intent
        QBCVault.Intent memory intent2 = _withdrawIntent(vault, 1);
        bytes memory sigReuse = _sign(vault.intentHash(intent2), 0);
        vm.expectRevert(QBCVault.LeafIndexMismatch.selector);
        vault.executeIntent(intent2, "", sigReuse);
    }

    function test_VaultRejectsExhaustedTree() public {
        QBCVault vault = _deployVault();
        for (uint32 leaf = 0; leaf < 4; leaf++) {
            QBCVault.Intent memory intent = _withdrawIntent(vault, leaf);
            vault.executeIntent(intent, "", _sign(vault.intentHash(intent), leaf));
        }
        assert(vault.remainingLeaves(KEY_ID) == 0);
        QBCVault.Intent memory intent = _withdrawIntent(vault, 4);
        bytes memory sig = _sign(vault.intentHash(intent), 0);
        vm.expectRevert(QBCVault.LeafExhausted.selector);
        vault.executeIntent(intent, "", sig);
    }

    function test_VaultLeafIndexRollsBackOnDispatchFailure() public {
        QBCVault vault = _deployVault();
        QBCVault.Intent memory intent = _withdrawIntent(vault, 0);
        intent.amount = 100 ether;
        intent.value = 100 ether;
        bytes memory sig = _sign(vault.intentHash(intent), 0);
        vm.expectRevert(QBCVault.TransferFailed.selector);
        vault.executeIntent(intent, "", sig);
        (,,,,,, uint256 nextLeaf,) = vault.rootKey(KEY_ID);
        assert(nextLeaf == 0);
        assert(vault.remainingLeaves(KEY_ID) == 4);
    }

    /// @notice Regression test for the burned-leaf deadlock: leaf 0 is
    ///         revealed by a dispatch that reverts, so the client (which
    ///         persisted next_leaf_index = 1 before releasing the
    ///         signature) must be able to move on to leaf 1 instead of
    ///         re-signing a second digest with leaf 0.
    function test_VaultLeafOneSucceedsAfterLeafZeroDispatchFailure() public {
        QBCVault vault = _deployVault();
        QBCVault.Intent memory failed = _withdrawIntent(vault, 0);
        failed.amount = 100 ether;
        failed.value = 100 ether;
        bytes memory failedSig = _sign(vault.intentHash(failed), 0);
        vm.expectRevert(QBCVault.TransferFailed.selector);
        vault.executeIntent(failed, "", failedSig);
        (,,,,,, uint256 nextLeafAfterFailure,) = vault.rootKey(KEY_ID);
        assert(nextLeafAfterFailure == 0);

        // Same nonce (the failed intent consumed nothing), next leaf.
        QBCVault.Intent memory intent = _withdrawIntent(vault, 0);
        vault.executeIntent(intent, "", _sign(vault.intentHash(intent), 1));
        assert(RECIPIENT.balance == 1 ether);
        (,,,,,, uint256 nextLeaf,) = vault.rootKey(KEY_ID);
        assert(nextLeaf == 2);
        assert(vault.remainingLeaves(KEY_ID) == 2);

        // Anti-reuse still holds for every leaf below the high-water mark.
        QBCVault.Intent memory intent2 = _withdrawIntent(vault, 1);
        bytes memory reuseLeaf1 = _sign(vault.intentHash(intent2), 1);
        bytes memory reuseLeaf0 = _sign(vault.intentHash(intent2), 0);
        vm.expectRevert(QBCVault.LeafIndexMismatch.selector);
        vault.executeIntent(intent2, "", reuseLeaf1);
        vm.expectRevert(QBCVault.LeafIndexMismatch.selector);
        vault.executeIntent(intent2, "", reuseLeaf0);
    }

    /// @notice A far skip (several burned leaves) is accepted and lands
    ///         the high-water mark past the used leaf; indices at or
    ///         beyond the leaf count are still rejected.
    function test_VaultAcceptsFarLeafSkipAndRejectsBeyondLeafCount() public {
        QBCVault vault = _deployVault();
        QBCVault.Intent memory intent = _withdrawIntent(vault, 0);
        bytes memory beyondSig = _sign(vault.intentHash(intent), 4);
        vm.expectRevert(QBCVault.LeafExhausted.selector);
        vault.executeIntent(intent, "", beyondSig);

        vault.executeIntent(intent, "", _sign(vault.intentHash(intent), 3));
        assert(RECIPIENT.balance == 1 ether);
        (,,,,,, uint256 nextLeaf,) = vault.rootKey(KEY_ID);
        assert(nextLeaf == 4);
        assert(vault.remainingLeaves(KEY_ID) == 0);

        QBCVault.Intent memory intent2 = _withdrawIntent(vault, 1);
        bytes memory exhaustedSig = _sign(vault.intentHash(intent2), 3);
        vm.expectRevert(QBCVault.LeafExhausted.selector);
        vault.executeIntent(intent2, "", exhaustedSig);
    }

    function test_VaultRejectsMalformedHbsPublicKey() public {
        address[] memory guardians = new address[](1);
        guardians[0] = address(0x6001);
        bytes32 alg = verifier.algorithmId();
        uint32 ver = verifier.version();
        vm.expectRevert(QBCVault.InvalidConfig.selector);
        new QBCVault(
            address(verifier),
            alg,
            ver,
            KEY_ID,
            bytes("not-a-valid-hbs-public-key"),
            guardians,
            1,
            1 days,
            2 days
        );
    }

    function test_RotateBeforeExhaustion() public {
        QBCVault vault = _deployVault();
        // Burn 3 of 4 leaves, then rotate with the last leaf.
        for (uint32 leaf = 0; leaf < 3; leaf++) {
            QBCVault.Intent memory spend = _withdrawIntent(vault, leaf);
            vault.executeIntent(spend, "", _sign(vault.intentHash(spend), leaf));
        }
        assert(vault.remainingLeaves(KEY_ID) == 1);
        bytes32 newKeyId = keccak256("hbs-root-2");
        bytes memory data = abi.encode(
            KEY_ID, newKeyId, _publicKey2(), verifier.algorithmId(), verifier.version()
        );
        QBCVault.Intent memory intent = QBCVault.Intent({
            chainId: block.chainid,
            vault: address(vault),
            action: QBCVault.Action.RotateRootKey,
            target: address(0),
            calldataHash: keccak256(data),
            token: address(0),
            amount: 0,
            value: 0,
            nonce: 3,
            expiry: block.timestamp + 1 hours,
            algorithmId: verifier.algorithmId(),
            verifierVersion: verifier.version(),
            keyId: KEY_ID
        });
        vault.executeIntent(intent, data, _sign(vault.intentHash(intent), 3));
        (,,, bool oldActive, bool oldRevoked,,,) = vault.rootKey(KEY_ID);
        (,,, bool newActive, bool newRevoked,, uint256 newNext, uint256 newCount) =
            vault.rootKey(newKeyId);
        assert(!oldActive && oldRevoked);
        assert(newActive && !newRevoked && newNext == 0 && newCount == 4);
    }

    function _publicKey2() internal pure returns (bytes memory) {
        // Different seed tree: reuse leaf derivation with a tweaked root by
        // committing to a distinct height-2 root value.
        bytes32 root = keccak256("hbs-root-2-tree");
        return abi.encode(uint8(2), uint8(2), keccak256("hbs-root-2-key-id"), root);
    }

    /// @notice executeIntent calldata byte-parity with the Python/Rust clients.
    function test_ExecuteIntentCalldataParityVector() public view {
        QBCVault.Intent memory intent = QBCVault.Intent({
            chainId: 97,
            vault: address(0x1111111111111111111111111111111111111111),
            action: QBCVault.Action.WithdrawNative,
            target: address(0x2222222222222222222222222222222222222222),
            calldataHash: keccak256(""),
            token: address(0),
            amount: 1 ether,
            value: 1 ether,
            nonce: 7,
            expiry: 1_900_000_000,
            algorithmId: bytes32(0xaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa),
            verifierVersion: 1,
            keyId: bytes32(0xbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb)
        });
        bytes32 intentDigest =
            bytes32(0x0fb3a38c5cf0cb42a391df049d0d71700ae71ca5051c56bbcb68efef22101ae6);
        bytes memory signature = abi.encodePacked(
            keccak256(
                abi.encodePacked("MOCK_QBC_SIGNATURE_ONLY_FOR_TESTS", bytes("mock-public-key-1"), intentDigest)
            )
        );
        bytes memory payload = abi.encodeCall(QBCVault.executeIntent, (intent, bytes(""), signature));
        assert(payload.length == 580);
        assert(
            keccak256(payload)
                == bytes32(0x1cd1bc0489fe184eae6d408edb875567b5ad3f53fb28530506465ef4f105b61f)
        );
    }
}

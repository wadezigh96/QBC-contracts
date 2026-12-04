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

/// @notice QBC-HBS v1 tests. The embedded vector was produced by the Python
///         client (seed 0x00..0x1f, height 2, golden intent digest) and is
///         also asserted in the Rust client tests.
contract QBCHBSTest {
    VmHBS internal constant vm = VmHBS(address(uint160(uint256(keccak256("hevm cheat code")))));
    bytes32 internal constant GOLDEN_DIGEST =
        bytes32(0x0fb3a38c5cf0cb42a391df049d0d71700ae71ca5051c56bbcb68efef22101ae6);
    bytes internal constant GOLDEN_PUBLIC_KEY = hex"0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000215f4b91a62adbe4c7db8db62dcb4cccfe428a042aa0ec619eaaab7ade86c39071b1b0e3afb60703c16a16dc6efa939a3b36b8cf94c5538dcc282bb8e75a72c38";
    bytes internal constant GOLDEN_SIGNATURE = hex"000000000000000000000000000000000000000000000000000000000000000030a665a51a476f65a3df5babb5285a76da1383f8dc8e1792b732feb86fa2f1b9f139608252f8e3a75265742b6837b53a6a32f0200535a215c5a2457c0f0ca8c6d89eb1eac1d19735bcb1bfd07395a69d2bf88cd44512d7f52633ce9728982c8c086a23f0c0d9bd083e55a46502d4eab6754c4727059f415371fef80694c97667d9854d904c03a22b7a332f14c61b93fbf58aaf5dd8118a80e5406fdb7033a250ab6b7052fca96a46b3370b0184878b425e470b1e16d5164e7061ab0c43665dfbe0d99111ea9b463002aff3d675ccf682888bdef2b90e319b85564a9624e2f0e8671df997a159f21761492c7d94207d791971dff10e55cc2216d02456a1b67fcd4eb450d803efc492df8f67f940cc1762444c45b5da270d27a2139a43e0709f28005590ee70077b896cad2ab1148f2b4cf74b755d85cf2d3249e9c59e52852ab9f55f76cf918fb84b7cbf465f90ad7c9f87078502d5471181c9fb4a7885c320a04b27efa1850ed14d0d44e6448659c0c7d4d07783f9ce33068071607f9319f6d79154b2e247a523e5941d02753b5351103b18db2910f657e0a5a5d87bfed995fa9e94a1a7eea527295d2c74af910c55db3a77872b1e490937db7e219360c15cde3aba9bd25069b565a01b8263b4dbbe91e518ec058a73aceac3b81f83ceebef911feb46fe8a0fd70048ed494cc58cf3db1b10f169b9dc75bc0cf436068fe702bddc7078d8d5911522344846e33f353541493d7a711b2a63433afa46a39af7be471ab76c9d4a7eba0560f0bf7924bef1c63e6eabb52d7d337e048ee8f87f5622ecfe813636376e5b0e4d42244e485467a10cafa71de20304cd2fff54d6c58f2748998ee0ef02bb85e5f9c2a9a4a1c3882a7e52d66f66e1340bf6eb1032af4b26600bb758b6547586b55d32c53467ccbb174daeda8f06d69eac5f9c13845b3e6aac91b73991fd87638a9bb5ab00abc58d09c86ef558a49e9f6eabb8cfd8814bce38beaf828478f98b01db0fba20f42cde4ff9e68d950f1ea62ea52ca68f689401e448b5a43581fb64dd40ab80c31ed803e22ad3857485800cf3843b06866c993ec589f820c903b87abbb8b792b23211834a950af201704a6d66a49fea781801d2c94f845e7c397cd39f6a4bfebf7d4cb549eea556bc9e17e0102fc61076bfb393edcc6401d5537d483d3a45d83c6a423f6ec463eebb346f9e327a533f6b934bd4aaf70403a0d7068939b427307e1438170665b21c801eed7dddaa641dc0fdefbf2b2f1d9c90d08102ab859f602c51bc29b496855acc35503a9831f121e40f8d1a5c314d7e65f3670de109e009f9b0e58dd63f15a489dbc96c8eb8e8f28c95e97a8bf413364b027a640fa862d4454d4f40695a9869dc54ee7ca82654d3ef8147da9fc4f237dd4277fe87739aedbdeaad87f0dd6ec798ab5eea63186396ac1bf250e201db914fadbde3f4aab8e218bdee2200948fe0941e62d620fc5047536a3fbca5e909620216b48bfc2c3398cec7e4a639a4efd8391650d76d3097003f4f40c2fc1bd0170361fc5189218839ab0c2d6a305244272365a4bfc26af53eba606aec54e7706095859b7ecfda15c0147a3156b7da49572141836bad447e8f3213688e45d0fbee13bc89b67ab38e7052610fc10c328795233e73c3143ef1ecc52bdc3a6a141cc55d8398f2cad724ddad866f5b1283bce9fb49c32edaaa9dc3dffcd3f73e5708c729d1a1d8e720b9c4a50968791145102ad4e1f82059aa400648dbcc6c38b23292f35df702185efb7f74ddffdb55dc062f5f9e557fe73b1332689d6424c898fb2acb4afa9c44c3748bbdd2fd1d961592d8615c35c6fb4ef7fc6d9499089546a17b863fbdc29738d1045fe08e7091d5507e7d553a1b8e6d24d063efa08cee7cb7ee56954f383f298d6f466e7c45c3018735b25a6b360786fd8be26161d67b99ae8b5c2f6c967359df3bd006edd62782cf497063d25047507c378204153a6d6c5593f37a96e030d30901a668f75e38889704739a8a0614141167e12c0d46f705a71c72759aae098bf580a36d321a00cd4b723e6c5105969519859b004b4523367b60c7e82cd52509ac5f6dbe89b10841f1c4b2c36e1c611a3a7c5f7058d51d2cd9489bd0266ccad179dcf18e9f4d073163f1fcf8b8837ac22bebfbc1e9716eea94838b6b744e15b0284afcacd83e9f5137cc3b907622d4244e0e1a97015a9fabd95179f38f4e9da7e331883f6f4ec80d7db54e6b133a98590e5611c415c0abd0ac86b8bf63b6d55b96367248e2ca224f12d02039bb635117ea2766741cdbc2ca624ce93f93dc0b4b9f03f75933be4282a85bc64db46bcc4f5ef15b8da61bbde4098174bd221548bd24f2c0d64bf04f588090babc9122ef7df96a31ba82958c687388fae297b03a4f994c44e3e5b658275adf3247b7391d9b17172a46fd8bb981904823593c24c571e26aced99343aff75d00887cc01bd492e43797779097d22cd3bf18d945f510aca191a7381fba62464bdbcacaa769308456cd077877fc0926a39f5eafa1d185f899fdcc0d3fa2f723679ae560c83ef11012a08bbf926b9c55f9421fcf746d5384fbbb4871e9e6980a4f40ddc487bd6dd6f5fa8f42c6e8c85ac75c2802320baf3ff04f00c750b9909036e38877d2d96a82a58337121da3982f17a7f5e1add5395d4f19a5bcdec88191ab8eea4fca28dc714864ee68ff78fc40be8f4b41fe9c503a66192bfb470e23c4bfd0702e1252aec9a657028ba3a18366028f3ba9565273e7f0733409d031c6098962be1bd5d53fc560c17728dc81b06ced8b64833c0a15aaf44451abcb4f5f08ce1748df3dd9199659b17467f6209450c9460561c10befeaddb37b9e576d30851e7a3bbbfab4f52763772051208d4af4386d0a17aecab80b07790d07c6c774829b83cc1018ec2c18c70c8e61cf88a225201486de0b70922b2ccfbf1b936bb06f576fc97593febf21fa766ea91d0fec16d28c555e2c36f0083789b0ba69ba5c01cf00f76e4e54ad3445804026f6f09000000000000000000000000000000000000000000000000000000000000008a00000000000000000000000000000000000000000000000000000000000000002014e3a9b225c15003a2243f5c223de6abfa7de645a0bcadfebdb65f3fcde7281d5a3e3e993c0cd1b74e8b63084638f1e7072d794dfc95af5aaea38300dd9a33b";
    bytes internal constant OTHER_PUBLIC_KEY = hex"0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000211111111111111111111111111111111111111111111111111111111111111110975cce4961e27ace100729cab30d16c54fe96bf1a8a2bd692f89fb5b2d6c83f";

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
    //     client construction (seed-derived chains, height 2, 4 leaves). ---

    bytes32 internal constant SEED = bytes32(uint256(0x5eed));
    bytes32 internal constant KEY_ID = keccak256("hbs-root-1");
    address internal constant RECIPIENT = address(0xBEEF);

    function _keyIdentifier() internal pure returns (bytes32) {
        return keccak256(abi.encodePacked("QBC_HBS_KEY_ID_V1", SEED, uint8(2)));
    }

    function _chainStart(uint32 leaf, uint16 chain) internal pure returns (bytes32) {
        return keccak256(abi.encodePacked("QBC_HBS_SECRET_V1", SEED, uint8(2), leaf, chain));
    }

    function _advance(uint32 leaf, uint16 chain, bytes32 value, uint256 startStep, uint256 steps)
        internal
        pure
        returns (bytes32)
    {
        for (uint256 step = startStep; step < startStep + steps; step++) {
            value = keccak256(
                abi.encodePacked(
                    "QBC_HBS_CHAIN_V1", _keyIdentifier(), leaf, chain, uint8(step), value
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
            abi.encodePacked("QBC_HBS_NODE_V1", _keyIdentifier(), level, position, left, right)
        );
    }

    function _leaf(uint32 leaf) internal pure returns (bytes32) {
        bytes32[67] memory ends;
        for (uint16 chain = 0; chain < 67; chain++) {
            ends[chain] = _advance(leaf, chain, _chainStart(leaf, chain), 0, 15);
        }
        return keccak256(abi.encodePacked("QBC_HBS_LEAF_V1", _keyIdentifier(), leaf, ends));
    }

    function _publicKey() internal pure returns (bytes memory) {
        bytes32 left = _node(0, 0, _leaf(0), _leaf(1));
        bytes32 right = _node(0, 2, _leaf(2), _leaf(3));
        bytes32 root = _node(1, 0, left, right);
        return abi.encode(uint8(1), uint8(2), _keyIdentifier(), root);
    }

    function _sign(bytes32 digest, uint32 leaf) internal pure returns (bytes memory) {
        uint8[67] memory digits;
        uint256 checksum = 0;
        for (uint256 i = 0; i < 32; i++) {
            uint8 b = uint8(digest[i]);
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
        return abi.encode(uint256(leaf), revealed, path);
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
        return abi.encode(uint8(1), uint8(2), keccak256("hbs-root-2-key-id"), root);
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
        bytes memory signature =
            abi.encodePacked(keccak256(abi.encodePacked("MOCK_QBC_SIGNATURE_ONLY_FOR_TESTS", bytes("mock-public-key-1"), GOLDEN_DIGEST)));
        bytes memory payload = abi.encodeCall(QBCVault.executeIntent, (intent, bytes(""), signature));
        assert(payload.length == 580);
        assert(
            keccak256(payload)
                == bytes32(0x1cd1bc0489fe184eae6d408edb875567b5ad3f53fb28530506465ef4f105b61f)
        );
    }
}

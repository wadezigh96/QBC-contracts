// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

import {QBCHBSVerifier} from "../src/QBCHBSVerifier.sol";

/// @notice QBC-HBS v2 attack tests. Vector: seed 0x00..0x1f, identifier
///         0x20..0x3f, height 2, randomizer 0xa0..0xbf, digest
///         keccak256("qbc-v2-golden-intent").
contract QBCHBSV2Test {
    bytes32 internal constant GOLDEN_DIGEST = bytes32(0xd12e6fa7b7a09f3b0eb519a46bf0d27cc7b531e25569619e6c1e9b340eadb09b);
    bytes internal constant GOLDEN_PUBLIC_KEY = hex"00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f65e2fa34f1a9ffe7b4334e349057b72ad88c12c6052ee7cb4d8dfa2070df53e2";
    bytes internal constant GOLDEN_SIGNATURE = hex"0000000000000000000000000000000000000000000000000000000000000000a0a1a2a3a4a5a6a7a8a9aaabacadaeafb0b1b2b3b4b5b6b7b8b9babbbcbdbebf2f54219b365f32fe02493425be464043589b74e35065353754e5135635b0515357e6b3e831e8a6172c2ba83d8ae73c8d2b6b39e51192cce37b3c90b3a49c715a1f4b8c3e49ae23a37f542d55b510ebae71ec7425000d91b90966611f1512cb0d4cc07d76451599f486db906877bbf1c2cd426ab92cc0e612b8bfcbdbfe73e95827ba37e6ab71a22c912e3496f074a9878bd43b782d4b75e628e5545376b20e588cefcbf6c67b73ff89714394488f67f60e5c56b325aa3896515b90a58be534af8e518bd1a4e84fe789b5e6cd5f406e8d57102e70ec78b6ce641d46b281c376a0d858f4014958eb4df55c4ed4b26f7d8ca4297ef474561bf7a880f9e35b6dc6d80ef279ea55a8b70c636cba7b317cb55e25f69497cc7865d9b9205fdb2986ca33300c7cca3446bbb53c63ba88d271054a5ab68ea75751c1147b26113ef829d71f3bb0464618322b84990c4d501ef29f8fc5bab8910d0476af396bf4b78483c72686c212250206f5d7836af52fbe00dd8cad7abadf042d3af4787331ef189c816beb54c76936f73ad06e27f7db735c9a21bf2b274f9068ba3423ba9c04f23a13415690142d8d1c19f2c9aff671d19ac17be3b0bb8a5812c5969e22b87feff2ed429b308c6864b2955da4524e150673fd767639e80766f6e5c5d3704b6dca3885f763a3a1ee99eaade3384e52e738985adebd46da145ea5826ee0f6cce392bc992fb9cc93da2109bbfe162794e54a79f30c18144a754273d3f0aa74097a7f957ddbe65c8643edc672b35ea4d76299ba34f1d97bd7ebd5efe186ede03ae96e84692d20d9090ac57d65e8d7a720596a6a59d5f04538bc79096ebffa3979baf0eab46b6f9ea14eaedbf16f3f13ad9cfcb6453bf12110dcfb316d04ab7b8a8be50fba120376354129cdb763d447d4ca23994f78f82a420ad54f5b91d30022806ba9e2f133e06850a134c188680aa1233be65c663acfe47386e06d3d2b21998a45439aaeba3c2e557b32b5a66d6cbbfcdc3a18d3d8bc7d211db9d568c7bc46bebc4825f3a436dbccb02dda06e064611c99eeff361524c8b43352481fb0157c058564edf1a5eccea862a698121278b88e8f7b0db4990134f3eceba5cc10ce286e2d2dfa903b75ba67cc42c57bfa18ddf12ff474cc36cee27ff9426d5ceaf420b8bb31da7aa1059a930df198b03dcb5476a95d1843b70107530cacd74c57a6f62f825254bda6727192c0967556fc6c8e23dea7e4adb6736bbda85f50e173cd2d7eb3df854a6f45eb937ac29e6d6c3a3b81045590812d5e88169bee407d18fdb1d9fceb2b19574b9eb35f64603ac9efdf9633a246a9f7ac04adcd06dcbe2b40b6dc53d76e4dc4044c6e49f79ce20ba70a93501ca20c8a36d85b945899cdfe2981285a5263d4ec1027321182e56cdd2cd49117bb9d62cde7397bccaa49b503efdfa3f964becda16ef1a58d9650f00b062f810cd4ca919e81eac7f89960aeb68863aabaebeb157eb6d9d39923222c8aadab38475bd64284e53d922e73954db626a7ed75c1c5c2e9e4212e3a19fd37a9581d62d6cde9e16666f5d086f0741604b68793a8712a3a194adc780c6de152104c2788823584f492267fac384db4a9cda5fbc4849e4adc7e898637e4f2ea4a77b55441b6001a936f74d94d962ed29ca8bb586041497d7ea5a5668cbde264356000dc4aefa158614bc373040bbc343d229b66c00f662a106ba859325bc0c99cd78f37ce414ba543cc83f65b536d489beb35ab8c7b40aeedabfa2a32048bad04bb37455041a64ced80b5077f51e35bd1fdb3a2599127eb623993131888f43d95e2281acd37c6c3d14b656c3d097d34989980aff88501d2d6f43523cb3927520263bac46bb5760c0902ad55eef39abb5840026090099923465ea30c795b6bc1ba27aad44d7a200faad856127fbf9198da4f13405d5bd84916c5940108d88fa7e667d427857c7662a660241863e10adeb8e0e07c986e371f3bbcb6242bb400bb05016a20f2e55abb597eb3c18eb93788e4c9a2290b276695dc7a8f7f1231c992aa2c98353c93799b4604149b3f5a6cef52c994e06a39cb24c2548669f3ad2e94049a633109fb59ca70f2460be9921b875ed2deaed4e18450847030e6b7a4f2a984c9425791f6552a86ae5b503b2bf52527026711fc58d083f47932ced35bc2022026d0bc66cd2b8aa206090d7c27378cb33c6e9d643be7c3b7c716ee27e9fe1c07e3c843f6f652949e77ff778e91dd0a66247d033a1aecefe2fb12400d9ac21845382b8645c24477a25ad511c27806c1167b82a39369554bd79e64840625aea154a3a08f43d7a44cc243a9c638ce278637b2a3f58555aea93484d474bcc83851f1f3bb956f662cd0dd3c1ee5c12bc0a33f627af0d3c93fcad03ade494f51061bec0d84a7ddaf58844d8e6463345a5addfdddce8d2528d26c3bb9554a55bf0487a1724d11d40d42b6db6f11418e5e48fdfe7c9a8bf28e862d6d814aeec1793dd2b95ab7b195757d005978fbfa1c936b5899177db4b38f48959e0770d717524f84a8d005814e944e38f5680cd71313bbd5ee203452dac0c8fc4ee17fd853dbdbc0a3d697f3637902be5343a88ba0bd65632211b284ab4d4bf412d5fe2cbbc272c1fc30ca0cf78266731a257bad5724ce0256d12fb49d5e3b13419adf128176f3adf782ff359f87f1a7702faca5f9b6ad5065f8107682e6113bacb2671414d5e82e58d77086c47e5430f8732d41454cc850e5135d9adf7ecd643b903bc02561e2789a6cbd09ef63f59147697cb2462c5fa253770e54fa980735a2235af4d4ea864aa7d7e2ad9f064e0caf48e30cf9fc4fa2ed346ac65bb5db50c3c3c22f22e9a9a9082598fba914e76aece0629978fabacac35bb252c0c8d2103abc025ed56a940661dea8d201f9ba521f04d95c7a829755b63e62f259a4596570747be74ab1d526b9cf389b6e7efc9e053d1e56fe74431ab1796c6592d4ad8c6c66f1f36596812a32e38b3a5c6718d40411888764d5cfeebbd653b96f0fc73a7a00000000000000000000000000000000000000000000000000000000000008c000000000000000000000000000000000000000000000000000000000000000021f64ba0fc677bd40766769c8293e986a4ee929497d4a4fe3a5f51c871680dd6985b5da5d51e10d7015a0a6e97ce77bc3b12153a4375d79102eefa52dc79ac8a2";

    QBCHBSVerifier internal verifier;

    function setUp() public {
        verifier = new QBCHBSVerifier();
    }

    function test_V2VectorVerifies() public view {
        assert(verifier.verify(GOLDEN_PUBLIC_KEY, GOLDEN_DIGEST, GOLDEN_SIGNATURE));
        assert(verifier.leafCount(GOLDEN_PUBLIC_KEY) == 4);
        assert(verifier.signatureLeafIndex(GOLDEN_SIGNATURE) == 0);
    }

    function test_V2RejectsTampering() public view {
        // Tampered randomizer
        bytes memory badRandomizer = GOLDEN_SIGNATURE;
        badRandomizer[32] = bytes1(uint8(badRandomizer[32]) ^ 0xff);
        assert(!verifier.verify(GOLDEN_PUBLIC_KEY, GOLDEN_DIGEST, badRandomizer));
        // Transplanted revealed values across chains
        bytes memory transplanted = GOLDEN_SIGNATURE;
        for (uint256 i = 0; i < 32; i++) {
            bytes1 tmp = transplanted[64 + i];
            transplanted[64 + i] = transplanted[96 + i];
            transplanted[96 + i] = tmp;
        }
        assert(!verifier.verify(GOLDEN_PUBLIC_KEY, GOLDEN_DIGEST, transplanted));
        // v1 public-key version rejected, not reinterpreted
        bytes memory oldVersion = GOLDEN_PUBLIC_KEY;
        oldVersion[31] = bytes1(uint8(1));
        assert(!verifier.verify(oldVersion, GOLDEN_DIGEST, GOLDEN_SIGNATURE));
        // Leaf index beyond leaf count
        bytes memory badIndex = GOLDEN_SIGNATURE;
        badIndex[31] = bytes1(uint8(4));
        assert(!verifier.verify(GOLDEN_PUBLIC_KEY, GOLDEN_DIGEST, badIndex));
        // Forward-only forgery for a different digest
        assert(!verifier.verify(GOLDEN_PUBLIC_KEY, keccak256("other"), GOLDEN_SIGNATURE));
    }

    function _copy(bytes memory input) internal pure returns (bytes memory out) {
        out = new bytes(input.length);
        for (uint256 i = 0; i < input.length; i++) {
            out[i] = input[i];
        }
    }

    function test_V2DeterministicMalformedInputsAreRejected() public view {
        // Differential fuzz seed shared with Rust and Python tests:
        // LCG state 0x12345678, multiplier 1664525, increment 1013904223.
        bytes memory goldenKey = _copy(GOLDEN_PUBLIC_KEY);
        bytes memory goldenSignature = _copy(GOLDEN_SIGNATURE);
        assert(verifier.verify(goldenKey, GOLDEN_DIGEST, goldenSignature));

        bytes memory mutated = _copy(goldenSignature);
        mutated[31] = bytes1(uint8(4));
        assert(!verifier.verify(goldenKey, GOLDEN_DIGEST, mutated));
        mutated[31] = goldenSignature[31];
        mutated[0] = bytes1(uint8(0x80));
        assert(!verifier.verify(goldenKey, GOLDEN_DIGEST, mutated));
        mutated[0] = goldenSignature[0];
        mutated[69 * 32 + 31] = bytes1(uint8(mutated[69 * 32 + 31]) ^ 1);
        assert(!verifier.verify(goldenKey, GOLDEN_DIGEST, mutated));
        mutated[69 * 32 + 31] = goldenSignature[69 * 32 + 31];
        mutated[70 * 32 + 31] = bytes1(uint8(3));
        assert(!verifier.verify(goldenKey, GOLDEN_DIGEST, mutated));

        {
            bytes memory truncated = new bytes(goldenSignature.length - 1);
            for (uint256 i = 0; i < truncated.length; i++) {
                truncated[i] = goldenSignature[i];
            }
            assert(!verifier.verify(goldenKey, GOLDEN_DIGEST, truncated));
        }
        {
            bytes memory extended = new bytes(goldenSignature.length + 1);
            for (uint256 i = 0; i < goldenSignature.length; i++) {
                extended[i] = goldenSignature[i];
            }
            assert(!verifier.verify(goldenKey, GOLDEN_DIGEST, extended));
        }
        {
            bytes memory truncated = new bytes(goldenKey.length - 1);
            for (uint256 i = 0; i < truncated.length; i++) {
                truncated[i] = goldenKey[i];
            }
            assert(!verifier.verify(truncated, GOLDEN_DIGEST, goldenSignature));
        }
        {
            bytes memory extended = new bytes(goldenKey.length + 1);
            for (uint256 i = 0; i < goldenKey.length; i++) {
                extended[i] = goldenKey[i];
            }
            assert(!verifier.verify(extended, GOLDEN_DIGEST, goldenSignature));
        }

        uint8[5] memory heights = [uint8(0), 1, 3, 17, 255];
        bytes memory mutatedKey = _copy(goldenKey);
        for (uint256 i = 0; i < heights.length; i++) {
            mutatedKey[63] = bytes1(heights[i]);
            assert(!verifier.verify(mutatedKey, GOLDEN_DIGEST, goldenSignature));
        }

        uint32 state = 0x12345678;
        mutated = _copy(goldenSignature);
        for (uint256 i = 0; i < 32; i++) {
            unchecked {
                state = state * 1664525 + 1013904223;
            }
            uint256 position = uint256(state) % goldenSignature.length;
            uint8 mask = uint8(1 + ((state >> 16) % 255));
            bytes1 original = mutated[position];
            mutated[position] = bytes1(uint8(original) ^ mask);
            assert(!verifier.verify(goldenKey, GOLDEN_DIGEST, mutated));
            mutated[position] = original;
        }
    }

    function test_V2DeterministicPublicKeyMutationsAreRejected() public view {
        // Continue the same LCG sequence used for the 32 signature
        // mutations above, matching Rust and Python.
        bytes memory goldenKey = _copy(GOLDEN_PUBLIC_KEY);
        bytes memory goldenSignature = _copy(GOLDEN_SIGNATURE);
        uint32 state = 0x12345678;
        for (uint256 i = 0; i < 32; i++) {
            unchecked {
                state = state * 1664525 + 1013904223;
            }
        }
        for (uint256 i = 0; i < 32; i++) {
            unchecked {
                state = state * 1664525 + 1013904223;
            }
            uint256 position = uint256(state) % goldenKey.length;
            uint8 mask = uint8(1 + ((state >> 16) % 255));
            bytes1 original = goldenKey[position];
            goldenKey[position] = bytes1(uint8(original) ^ mask);
            assert(!verifier.verify(goldenKey, GOLDEN_DIGEST, goldenSignature));
            goldenKey[position] = original;
        }
    }
}

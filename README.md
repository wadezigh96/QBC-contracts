# QBC Contracts

Solidity adapter contracts for [QBC](https://github.com/wadezigh96/QBC), the
experimental post-quantum authorization project for BNB New L1 vaults and AI
agents. The primary QBC implementation is the Rust core in the main QBC
repository; this repository contains only the on-chain BNB EVM adapter.

## Contents

- `src/QBCVault.sol` — persistent native/BEP-20 vault with signed-intent
  binding, replay and expiry protection, a versioned verifier registry,
  root-key rotation and revocation, timelocked policy changes, limited
  AI-agent sessions, and delayed guardian recovery.
- `src/QBCHBSVerifier.sol` — QBC-HBS v0, an original experimental stateful
  hash-based signature verifier designed from first principles (one-time
  hash-chain leaves under a Merkle root).
- `src/IQBCVerifier.sol` — verifier interfaces used by the vault.

## Status

Experimental prototype only. QBC-HBS v0 is not standardized or audited, is
not proven quantum-proof forever, and must not secure real funds without
independent cryptanalysis and audit. Tests also use a clearly named
`MockVerifier` that is not post-quantum cryptography.

## Test

```sh
forge test
```

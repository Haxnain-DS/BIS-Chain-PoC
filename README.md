# BIS-Chain: Central Bank Digital Currency (CBDC) Settlement PoC

This repository contains a Proof of Concept (PoC) for a multi-layered blockchain settlement system using **MultiChain**. The project demonstrates the issuance (minting), circulation, and destruction (burning) of Reserve-Backed Tokens (RBT) for interbank and cross-border settlement.

## Key Features
* **Multi-Currency Support:** Simultaneous management of `USD-RBT` and `EUR-RBT`.
* **Atomic Swaps:** Peer-to-peer exchange of assets between Central Banks (SBP and ECB) without a trusted intermediary.
* **Hierarchical Wallets:** Commercial bank sub-wallets (HBL, ING) managed within Central Bank nodes.
* **Compliance & Controls:** Implementation of wallet freezing and transaction restrictions for AML/KYC enforcement.

## Project Structure
* `/scripts`: DOS batch files for chain initialization and node setup.
* `/logs`: Detailed console outputs and transaction hashes.
* `/diagrams`: Visual workflow of the RBT lifecycle.
# Ethereum Voting DApp

Decentralized right-to-recall e-voting platform built as a B.E. Information Technology final-year project using **Solidity**, **Hardhat**, **Next.js**, **React**, **Ethers.js**, and **MetaMask**.

## Overview

Powered by `VotingContract.sol`, the application supports:

- **Election Commission Admin Flow:** Register candidates with on-chain agendas (`addCandidate`) and authorize eligible voters.
- **Voter Flow:** Connect via MetaMask / Web3Modal, review candidates and agendas, and cast a vote (`vote`) or **NOTA** (`999`).
- **Right to Recall:** Voters can recall a previously cast vote once (`recallVote`), decrementing the tally on-chain and emitting `VoteRecalled`.
- **Transparency:** Read-only candidate list and vote tallies directly from smart contract state (`getCandidates`).

## Tech Stack

- **Smart Contracts:** Solidity `^0.8.9`, OpenZeppelin Contracts (`Counters`), Hardhat
- **Frontend:** Next.js 12, React 18, Ethers.js v5, Web3Modal, Axios
- **Config:** Environment-based network configuration (`.env.example`)

## Project Structure

```text
ethereum-voting-dapp/
├── contracts/
│   └── VotingContract.sol      # Core voting, NOTA, and right-to-recall contract
├── scripts/
│   └── deploy.js               # Hardhat deployment script
├── hardhat.config.js
├── package.json
└── .env.example
```

## Quick Start (Local Hardhat Network)

1. `npm install`
2. Copy `.env.example` to `.env.local` if deploying beyond localhost.
3. Start a local Hardhat node: `npm run node`
4. Deploy locally: `npm run deploy-local`
5. Run the frontend: `npm run dev`

> **Note:** Sensitive environment files (`.env`, `.env.local`), build artifacts, and `node_modules` are intentionally excluded from version control.

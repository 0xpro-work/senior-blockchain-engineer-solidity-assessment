# Real-World Case Study: Marketplace Escrow Payment & Refund System

**Smart Contract Engineering Assessment — 30–40 minutes**

## Business scenario

A freelance marketplace connects customers with independent service providers. A customer deposits ETH into an escrow when hiring a freelancer. The freelancer receives the funds only after the customer approves the completed work. If the customer requests a refund before release, the customer receives the deposited ETH back.

Your task is to implement the core escrow contract in Solidity.

## Timebox

| Part | Time |
|---|---:|
| Escrow creation | 10 minutes |
| Payment release and refund | 10 minutes |
| Security improvements | 10 minutes |
| Tests and explanation | 5–10 minutes |

## Repository structure

```text
real-world-marketplace-escrow/
├── src/
│   └── MarketplaceEscrow.sol
├── test/
│   └── MarketplaceEscrow.t.sol
├── README.md
└── SecurityReview.md
```

## Candidate tasks

### 1. Implement escrow creation

Complete `createEscrow(address freelancer)`.

Requirements:
- Reject a zero freelancer address and the customer as freelancer.
- Reject zero ETH deposits.
- Allocate a unique escrow ID.
- Store customer, freelancer, amount, and `Funded` status.
- Emit `EscrowCreated`.

### 2. Implement payment release and refund

Complete:
- `releasePayment(uint256 escrowId)`
- `requestRefund(uint256 escrowId)`

Requirements:
- Only the customer may release payment or request a refund.
- The freelancer receives ETH after customer approval.
- The customer receives ETH when requesting a refund.
- Only a `Funded` escrow can be settled.
- An escrow cannot be released or refunded more than once.
- Emit the corresponding event.

### 3. Security improvements

- Follow Checks-Effects-Interactions.
- Protect external ETH transfers against reentrancy.
- Use custom errors for expected failures.
- Use `call{value: amount}("")` and handle failure safely.
- Do not use `tx.origin` for authorization.

### 4. Testing and explanation

At minimum, make the supplied tests pass and add tests for important edge cases. Explain how your implementation prevents reentrancy.

## Required interface

The starter contract already defines the enum, struct, mapping, events, custom errors, and function signatures. Keep the public interface unless you document a justified change.

## Setup

Install Foundry: https://book.getfoundry.sh/getting-started/installation

From this repository root:

```bash
forge install foundry-rs/forge-std
forge build
forge test -vvv
forge test --gas-report
```

The starter implementation contains intentional TODOs, so tests will fail until the contract is completed.

## Deliverables

Submit:
- Completed `src/MarketplaceEscrow.sol`.
- Updated `test/MarketplaceEscrow.t.sol`.
- Completed `SecurityReview.md`.
- A brief explanation of key security decisions.

## Evaluation rubric (100 points)

| Area | Points |
|---|---:|
| Solidity implementation | 30 |
| Business logic correctness | 25 |
| Security and access control | 25 |
| Testing | 15 |
| Code readability | 5 |
| **Total** | **100** |

## Interviewer guidance

Allow 30–40 minutes. Documentation access is permitted. Do not provide the implementation solution during the exercise. Assess working code, tests, and the candidate's explanation of security decisions.

## Scope and assumptions

- Native ETH only; ERC-20 support is out of scope.
- No dispute resolution, timeout, partial payment, marketplace fee, or upgradeability is required.
- The customer can request a refund at any time while the escrow remains funded. This is a simplified assessment rule, not a production marketplace policy.
- Do not deploy to mainnet or use real funds.

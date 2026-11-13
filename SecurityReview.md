# Security Review — Candidate

Answer briefly. Focus on the choices made in your implementation.

## 1. Reentrancy

What is reentrancy? Where could it occur in this escrow contract, and how does your implementation prevent it?

## 2. Checks-Effects-Interactions

Show the order of checks, state updates, and ETH transfers in your settlement functions. Why does the order matter?

## 3. Access control

Who is allowed to release payment or request a refund? How do you enforce this? Why should `tx.origin` not be used?

## 4. Failed ETH transfer

What happens if the freelancer or customer is a contract that rejects ETH? Does the escrow remain in a consistent state?

## 5. Double settlement

How do you prevent an escrow from being released and then refunded, or settled twice?

## 6. Further production considerations

Name two improvements you would make before using this design in a real marketplace (for example dispute resolution, timeouts, audit, monitoring, or emergency response).

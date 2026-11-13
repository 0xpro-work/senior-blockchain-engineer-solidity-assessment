// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @title Marketplace Escrow — 30–40 minute assessment
/// @notice Candidate starter file. Implement the TODOs; do not deploy with real funds.
contract MarketplaceEscrow {
    enum Status { None, Funded, Released, Refunded }

    struct Escrow {
        address customer;
        address freelancer;
        uint256 amount;
        Status status;
    }

    uint256 public nextEscrowId;
    mapping(uint256 => Escrow) public escrows;

    error InvalidFreelancer();
    error InvalidAmount();
    error EscrowNotFound();
    error Unauthorized();
    error InvalidStatus();
    error TransferFailed();

    event EscrowCreated(
        uint256 indexed escrowId,
        address indexed customer,
        address indexed freelancer,
        uint256 amount
    );
    event PaymentReleased(uint256 indexed escrowId, address indexed freelancer, uint256 amount);
    event RefundIssued(uint256 indexed escrowId, address indexed customer, uint256 amount);

    /// @notice Customer creates and funds an escrow.
    function createEscrow(address freelancer) external payable {
        // TODO:
        // 1. Reject address(0) and the customer as freelancer.
        // 2. Reject a zero ETH deposit.
        // 3. Allocate an ID and store all escrow details with Funded status.
        // 4. Emit EscrowCreated.
        revert("TODO");
    }

    /// @notice Customer approves completed work and releases ETH to freelancer.
    function releasePayment(uint256 escrowId) external {
        // TODO:
        // 1. Check escrow exists.
        // 2. Only customer may release.
        // 3. Require Funded status.
        // 4. Update status before external interaction.
        // 5. Transfer the exact amount with call(); revert on failure.
        // 6. Emit PaymentReleased.
        revert("TODO");
    }

    /// @notice Customer requests a refund while escrow is still funded.
    function requestRefund(uint256 escrowId) external {
        // TODO:
        // 1. Check escrow exists.
        // 2. Only customer may request refund.
        // 3. Require Funded status.
        // 4. Update status before external interaction.
        // 5. Transfer the exact amount with call(); revert on failure.
        // 6. Emit RefundIssued.
        revert("TODO");
    }

    // TODO: Add a reentrancy guard (or implement and explain an equivalent
    //       protection) for functions that make external ETH transfers.
}

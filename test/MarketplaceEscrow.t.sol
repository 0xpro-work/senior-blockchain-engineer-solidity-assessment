// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "forge-std/Test.sol";
import "../src/MarketplaceEscrow.sol";

contract MarketplaceEscrowTest is Test {
    MarketplaceEscrow internal escrow;
    address internal customer = makeAddr("customer");
    address payable internal freelancer = payable(makeAddr("freelancer"));
    address internal outsider = makeAddr("outsider");

    function setUp() public {
        escrow = new MarketplaceEscrow();
        vm.deal(customer, 10 ether);
        vm.deal(freelancer, 1 ether);
        vm.deal(outsider, 1 ether);
    }

    function _create() internal {
        vm.prank(customer);
        escrow.createEscrow{value: 1 ether}(freelancer);
    }

    function testCreateEscrowStoresDetails() public {
        _create();

        (address storedCustomer, address storedFreelancer, uint256 amount, MarketplaceEscrow.Status status) =
            escrow.escrows(0);

        assertEq(storedCustomer, customer);
        assertEq(storedFreelancer, freelancer);
        assertEq(amount, 1 ether);
        assertEq(uint256(status), uint256(MarketplaceEscrow.Status.Funded));
        assertEq(address(escrow).balance, 1 ether);
    }

    function testUnauthorizedReleaseReverts() public {
        _create();

        vm.prank(outsider);
        vm.expectRevert(MarketplaceEscrow.Unauthorized.selector);
        escrow.releasePayment(0);
    }

    function testCustomerCanReleasePayment() public {
        _create();
        uint256 beforeBalance = freelancer.balance;

        vm.prank(customer);
        escrow.releasePayment(0);

        assertEq(freelancer.balance, beforeBalance + 1 ether);
        (, , , MarketplaceEscrow.Status status) = escrow.escrows(0);
        assertEq(uint256(status), uint256(MarketplaceEscrow.Status.Released));
    }

    function testCustomerCanRequestRefund() public {
        _create();
        uint256 beforeBalance = customer.balance;

        vm.prank(customer);
        escrow.requestRefund(0);

        assertEq(customer.balance, beforeBalance + 1 ether);
        (, , , MarketplaceEscrow.Status status) = escrow.escrows(0);
        assertEq(uint256(status), uint256(MarketplaceEscrow.Status.Refunded));
    }

    // TODO (candidate): Add tests for zero deposit, invalid freelancer,
    // unauthorized refund, nonexistent escrow, double settlement,
    // failed ETH recipient, and a malicious reentrant recipient.
}

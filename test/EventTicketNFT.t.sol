 // SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import {EventTicketNFT} from "../src/EventTicketNFT.sol";

contract EventTicketNFTTest is Test {
    EventTicketNFT ticket;
    address user = address(1);

    function setUp() public {
        ticket = new EventTicketNFT(address(0), false);
    }

    function testMintTicket() public {
        vm.deal(user, 1 ether);

        vm.prank(user);
        ticket.mintTicket{value: 0.01 ether}(1);

        assertEq(ticket.balanceOf(user), 1);
    }

    function testWalletLimit() public {
        vm.deal(user, 1 ether);

        vm.startPrank(user);

        ticket.mintTicket{value: 0.03 ether}(3);

        vm.expectRevert();
        ticket.mintTicket{value: 0.01 ether}(1);

        vm.stopPrank();
    }
}
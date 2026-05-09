 // SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Script} from "forge-std/Script.sol";
import {EventTicketNFT} from "../src/EventTicketNFT.sol";

contract Deploy is Script {
    function run() external {
        vm.startBroadcast();

        new EventTicketNFT(address(0), false);

        vm.stopBroadcast();
    }
}
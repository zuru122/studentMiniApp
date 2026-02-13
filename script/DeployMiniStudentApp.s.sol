// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.20;

import {Script} from "forge-std/Script.sol";
import {MiniStudentAttendance} from "../src/MiniStudentAttendance.sol";

contract DeployMiniStudentApp is Script {
    MiniStudentAttendance public miniStudentAttendance;

    function run() public {
        // Start broadcasting transactions
        vm.startBroadcast();

        // Deploy the contract
        miniStudentAttendance = new MiniStudentAttendance();

        // Stop broadcasting transactions
        vm.stopBroadcast();
    }
}

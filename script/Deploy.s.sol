// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Script} from "forge-std/Script.sol";
import {EvidenceContract} from "../src/EvidenceContract.sol";

contract Deploy is Script {
    function run() external returns (EvidenceContract) {
        vm.startBroadcast();
        
        EvidenceContract evidenceContract = new EvidenceContract();
        
        vm.stopBroadcast();
        
        return evidenceContract;
    }
}

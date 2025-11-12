// SPDX-License-Identifier: MIT
pragma solidity 0.8.25;

import {Script, console} from "forge-std/Script.sol";
import {TayswapPair} from "../contracts/TayswapPair.sol";

/**
 * @title DeployTayswapScript
 * @notice Script untuk deploy kontrak TayswapPair
 */
contract DeployTayswapScript is Script {
    function run() external {
        vm.startBroadcast();

        console.log("=== Deploying TayswapPair ===");
        
        // Deploy TayswapPair
        TayswapPair pair = new TayswapPair();
        
        console.log("TayswapPair deployed at:", address(pair));
        console.log("Factory (deployer):", msg.sender);

        vm.stopBroadcast();
    }
}


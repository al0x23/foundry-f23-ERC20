// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {Script} from "forge-std/Script.sol";
import {TessaToken} from "../src/TessaToken.sol";

contract DeployOurToken is Script {
    uint256 public constant INITIAL_SUPPLY = 1000 ether;

    function run() external returns (TessaToken) {
        vm.startBroadcast();
        TessaToken tessa = new TessaToken(INITIAL_SUPPLY);
        vm.stopBroadcast();

        return tessa;
    }
}

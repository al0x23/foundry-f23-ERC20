// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {Test} from "forge-std/Test.sol";
import {TessaToken} from "../src/TessaToken.sol";
import {DeployOurToken} from "../script/DeployOurToken.s.sol";

contract OurTokenTest is Test {
    address Malo = makeAddr("Malo");
    address Alex = makeAddr("Alex");
    TessaToken public tessaToken;
    uint256 public constant INITIAL_TRANSFER = 10 ether;
    DeployOurToken public deployer;
    function setUp() public {
        deployer = new DeployOurToken();
        tessaToken = deployer.run();
        vm.prank(msg.sender);
        tessaToken.transfer(Malo, INITIAL_TRANSFER);
    }

    function testMaloBalanceAfterTransfer() public {
        assertEq(
            tessaToken.balanceOf(Malo),
            INITIAL_TRANSFER,
            "Malo should have the initial transfer amount"
        );
    }

    function testAllowances() public {
        uint256 initialAllowance = 1000;
        vm.prank(Malo);
        tessaToken.approve(Alex, initialAllowance);
        uint256 transferAmount = 500;
        vm.prank(Alex);
        tessaToken.transferFrom(Malo, Alex, transferAmount);

        assertEq(
            tessaToken.balanceOf(Alex),
            transferAmount,
            "Alex should have received the transfer amount"
        );
        assertEq(
            tessaToken.allowance(Malo, Alex),
            initialAllowance - transferAmount,
            "Allowance should be reduced by the transfer amount"
        );
    }
}

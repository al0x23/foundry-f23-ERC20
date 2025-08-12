//SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

contract ManualToken {
    mapping(address => uint256) private s_balances;
    function name() public returns (string memory) {
        return "Manual Token";
    }
    function totalSupply() public returns (uint256) {
        return 100 ether;
    }
    function decimals() public returns (uint256) {
        return 18;
    }
    function balanceOf(address account) public returns (uint256) {
        return s_balances[account];
    }

    function transfer(address recipient, uint256 amount) public {
        uint256 previousBalances = balanceOf(msg.sender) + balanceOf(recipient);
        s_balances[msg.sender] -= amount;
        s_balances[recipient] += amount;
        assert(
            balanceOf(msg.sender) + balanceOf(recipient) == previousBalances
        );
    }
}

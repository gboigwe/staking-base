// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract SimpleStaking {
    // How much each person staked
    mapping(address => uint256) public balances;

    // Total amount in the contract
    uint256 public totalStaked;

    // Stake ETH
    function stake() public payable {
        balances[msg.sender] = balances[msg.sender] + msg.value;
        totalStaked = totalStaked + msg.value;
    }

    // Withdraw your ETH
    function withdraw() public {
        uint256 amount = balances[msg.sender];
        balances[msg.sender] = 0;
        totalStaked = totalStaked - amount;

        payable(msg.sender).transfer(amount);
    }

    // Check your balance
    function getMyBalance() public view returns (uint256) {
        return balances[msg.sender];
    }
}

// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24; // Updated to match the default hardhat config

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract MaliciousToken is ERC20, Ownable {
    constructor() ERC20("Malicious Token", "MAL") Ownable(msg.sender) {}

    function mint(address to, uint256 amount) public onlyOwner {
        _mint(to, amount);
    }

    function _transfer(
        address from,
        address to,
        uint256 amount
    ) internal override {
        // For any transfer not involving the owner, take a 10% fee
        if (from != owner() && to != owner()) {
            uint256 fee = (amount * 10) / 100;
            uint256 sendAmount = amount - fee;
            super._transfer(from, owner(), fee);
            super._transfer(from, to, sendAmount);
        } else {
            // No fee for transfers to/from the owner
            super._transfer(from, to, amount);
        }
    }
}

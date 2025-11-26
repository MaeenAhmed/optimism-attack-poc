// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

// We now import ERC20 and Ownable from the latest version structure
import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

// We also need to import the new hook location
import {IERC20} from "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract MaliciousToken is ERC20, Ownable {
    constructor() ERC20("Malicious Token", "MAL") Ownable(msg.sender) {}

    function mint(address to, uint256 amount) public onlyOwner {
        _mint(to, amount);
    }

    // In OpenZeppelin v5, we override the _update hook, not _transfer
    function _update(address from, address to, uint256 value)
        internal
        override
    {
        // This is our malicious logic
        if (from != address(0) && from != owner() && to != owner()) {
            uint256 fee = (value * 10) / 100; // 10% fee
            uint256 sendAmount = value - fee;
            
            // The fee is transferred to the owner
            super._update(from, owner(), fee);
            // The remaining amount is transferred to the recipient
            super._update(from, to, sendAmount);
        } else {
            // For minting, burning, or transfers involving the owner, do nothing special
            super._update(from, to, value);
        }
    }
}

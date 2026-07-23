// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract LaunchToken is ERC20, Ownable {

    constructor(
        string memory name_,
        string memory symbol_,
        uint256 supply_,
        address creator_
    )
        ERC20(name_, symbol_)
        Ownable(creator_)
    {
        _mint(
            creator_,
            supply_ * 10 ** decimals()
        );
    }
}
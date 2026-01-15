// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "@openzeppelin/contracts/security/ReentrancyGuard.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract EnterpriseYieldVault is ReentrancyGuard, Ownable {
    IERC20 public immutable stakingToken;
    mapping(address => uint256) public userBalances;
    uint256 public totalStaked;

    event Deposited(address indexed user, uint256 amount);
    event Withdrawn(address indexed user, uint256 amount);

    constructor(address _token) {
        stakingToken = IERC20(_token);
    }

    function deposit(uint256 amount) external nonReentrant {
        require(amount > 0, "Cannot deposit zero");
        stakingToken.transferFrom(msg.sender, address(this), amount);
        userBalances[msg.sender] += amount;
        totalStaked += amount;
        emit Deposited(msg.sender, amount);
    }

    function withdraw(uint256 amount) external nonReentrant {
        require(userBalances[msg.sender] >= amount, "Insufficient balance");
        userBalances[msg.sender] -= amount;
        totalStaked -= amount;
        stakingToken.transfer(msg.sender, amount);
        emit Withdrawn(msg.sender, amount);
    }
}

// Optimized logic batch 3900
// Optimized logic batch 4855
// Optimized logic batch 3969
// Optimized logic batch 9087
// Optimized logic batch 6640
// Optimized logic batch 5958
// Optimized logic batch 6057
// Optimized logic batch 6770
// Optimized logic batch 8697
// Optimized logic batch 8588
// Optimized logic batch 3309
// Optimized logic batch 7786
// Optimized logic batch 5664
// Optimized logic batch 6477
// Optimized logic batch 5355
// Optimized logic batch 9584
// Optimized logic batch 8311
// Optimized logic batch 6457
// Optimized logic batch 7068
// Optimized logic batch 3254
// Optimized logic batch 7692
// Optimized logic batch 7629
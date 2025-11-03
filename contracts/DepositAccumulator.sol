// SPDX-License-Identifier: MIT
pragma solidity 0.8.26;

import "@zetachain/protocol-contracts/contracts/zevm/interfaces/UniversalContract.sol";

/// @title Cross-chain Deposit Accumulator
/// @notice Tracks deposits from connected chains via ZetaChain Gateway
contract DepositAccumulator is UniversalContract {
    uint256 public totalDeposits;
    mapping(address => uint256) public userDeposits;

    event Deposit(address indexed user, uint256 amount, uint256 userTotal);

    /// @notice Processes cross-chain deposits from ZetaChain Gateway
    /// @dev Extracts user address from message and updates deposit tracking
    function onCall(
        MessageContext calldata,
        address,
        uint256 amount,
        bytes calldata message
    ) external override onlyGateway {
        address user = message.length >= 20
            ? address(bytes20(message))
            : address(0);
        userDeposits[user] += amount;
        totalDeposits += amount;
        emit Deposit(user, amount, userDeposits[user]);
    }
}

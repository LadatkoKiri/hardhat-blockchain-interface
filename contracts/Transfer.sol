// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.39;

interface IWallet {
    function withdraw(address payable recipient, uint amount) external;
}

contract Transfer {
    address public immutable owner;
    IWallet public wallet;

    event TransferRequested(address indexed recipient, uint amount);

    modifier onlyOwner() {
        require(msg.sender == owner, "Not owner");
        _;
    }

    constructor(address walletAddress) {
        require(walletAddress != address(0), "Invalid wallet");

        owner = msg.sender;
        wallet = IWallet(walletAddress);
    }

    function sendETH(address payable recipient, uint amount) external onlyOwner {
        wallet.withdraw(recipient, amount);
        emit TransferRequested(recipient, amount);
    }
}
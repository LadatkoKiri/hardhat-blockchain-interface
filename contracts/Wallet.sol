// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.39;

contract Wallet {
    address public  immutable owner;
    address public transferContract;

    event Deposited(address indexed sender, uint amount);
    event Withdrawn(address indexed recipient, uint amount);

    modifier onlyOwner(){
        require(msg.sender == owner, "Not owner");
        _;
    }
    modifier onlyTransferContract(){
        require(msg.sender == transferContract, "Not authoriz");
        _;
    }
    constructor(){
        owner = msg.sender;
    }
    receive() external payable {
        emit Deposited(msg.sender, msg.value);
    }

    function setTransfer(address _transfer) external onlyOwner {
        require(_transfer != address(0), "Invalid address");
        transferContract = _transfer;
    }

    function getBalance() external view returns (uint) {
        return address(this).balance;
    }

    function withdraw(address payable recipient, uint amount) external onlyTransferContract {
        require(recipient != address(0), "Invalid recipient");
        require(amount > 0, "Invalid recipient");
        require(address(this).balance >= amount, "Insufficient balence");
        (bool success,) = recipient.call{value: amount}("");
        require(success, "Transfer failed");
        emit Withdrawn(recipient, amount);

    }
}
 
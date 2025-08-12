
// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

contract Wallet_Naiv {

    function deposit() public payable  {

    }

    function readBalance() public view returns (uint) {
        return address(this).balance;
    }

    function withdraw() public {
        
        payable(msg.sender).transfer(address(this).balance);
    }

}
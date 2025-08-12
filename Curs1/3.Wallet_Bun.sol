


// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

contract Wallet_Naiv {

    mapping ( address => uint ) public balances;

    function deposit() public payable  {


        balances[ msg.sender ] += msg.value;

    }

    function readBalance() public view returns (uint) {
        return address(this).balance;
    }

    function withdrawAll() public {
        uint  amount = balances[msg.sender] ;
        
        require(amount > 0, "Insufficient funds");
        balances[msg.sender] = 0;
        payable(msg.sender).transfer(amount);
    }

}
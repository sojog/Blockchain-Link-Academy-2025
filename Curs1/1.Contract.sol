// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

contract HelloWorld{
    
    int8 public  num;
    int8 private private_num;

    constructor(){  
        num = 123;
        private_num = 45;
    }

    function setNum(int8 _num) public {
        num = _num;
    }
    function getPrivateNum () public view returns ( int8) {
        return private_num;
    }


}

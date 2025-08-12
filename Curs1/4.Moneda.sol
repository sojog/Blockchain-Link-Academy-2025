

pragma solidity 0.8.30;

contract CoinDop { 

    string public name = "CoinDop";
    string public symbol = "CD";
    uint8 public decimals = 18;
    uint256 public totalSupply = 1000000000000000000000000000;
    mapping(address => uint256) public balanceOf;

    constructor (){
        balanceOf[msg.sender] = totalSupply;
    }

    // public, external, internal, private
    // view, pure, payable
    function transfer(address _to, uint256 _value) public returns (bool success) {
       
        require(balanceOf[msg.sender] >= _value);

        balanceOf[msg.sender] -= _value;
        balanceOf[_to] += _value;
        return true;
    }
    function purefunc   ()  public pure returns(uint8) {   
        return 10;
    }

}

// function name() public view returns (string)
// function symbol() public view returns (string)
// function decimals() public view returns (uint8)
// function totalSupply() public view returns (uint256)
// function balanceOf(address _owner) public view returns (uint256 balance)
// function transfer(address _to, uint256 _value) public returns (bool success)
// function transferFrom(address _from, address _to, uint256 _value) public returns (bool success)
// function approve(address _spender, uint256 _value) public returns (bool success)
// function allowance(address _owner, address _spender) public view returns (uint256 remaining)



// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

// Wrapped Ethereum (WETH) Assignment
// ETH can be deposited to receive WETH
// WETH can be withdrawn to receive ETH

contract WrappedEther {

    string public name = "Wrapped Ether";
    string public symbol = "WETH";
    uint8 public decimals = 18;

    uint256 public totalSupply;

    mapping(address => uint256) public balanceOf;

    mapping(address => mapping(address => uint256))
        public allowance;

    event Deposit(address indexed user, uint256 amount);
    event Withdrawal(address indexed user, uint256 amount);

    event Transfer(
        address indexed from,
        address indexed to,
        uint256 value
    );

    event Approval(
        address indexed owner,
        address indexed spender,
        uint256 value
    );

    // Deposit ETH and receive WETH
    function deposit() public payable {

        require(msg.value > 0, "Send some ETH");

        balanceOf[msg.sender] += msg.value;
        totalSupply += msg.value;

        emit Deposit(msg.sender, msg.value);

        emit Transfer(address(0), msg.sender, msg.value);
    }

    // Withdraw ETH by burning WETH
    function withdraw(uint256 amount) public {

        require(
            balanceOf[msg.sender] >= amount,
            "Insufficient WETH balance"
        );

        balanceOf[msg.sender] -= amount;
        totalSupply -= amount;

        emit Withdrawal(msg.sender, amount);

        emit Transfer(msg.sender, address(0), amount);

        (bool success, ) = payable(msg.sender).call{
            value: amount
        }("");

        require(success, "ETH transfer failed");
    }

    // Transfer WETH to another user
    function transfer(
        address to,
        uint256 amount
    ) public returns (bool) {

        require(to != address(0), "Invalid address");
        require(balanceOf[msg.sender] >= amount, "Insufficient balance");

        balanceOf[msg.sender] -= amount;
        balanceOf[to] += amount;

        emit Transfer(msg.sender, to, amount);

        return true;
    }

    // Approve another address to spend WETH
    function approve(
        address spender,
        uint256 amount
    ) public returns (bool) {

        allowance[msg.sender][spender] = amount;

        emit Approval(msg.sender, spender, amount);

        return true;
    }

    // Transfer WETH using allowance
    function transferFrom(
        address from,
        address to,
        uint256 amount
    ) public returns (bool) {

        require(to != address(0), "Invalid address");
        require(balanceOf[from] >= amount, "Insufficient balance");
        require(
            allowance[from][msg.sender] >= amount,
            "Allowance exceeded"
        );

        allowance[from][msg.sender] -= amount;

        balanceOf[from] -= amount;
        balanceOf[to] += amount;

        emit Transfer(from, to, amount);

        return true;
    }

    // Check ETH backing this contract
    function getBackingBalance() public view returns (uint256) {
        return address(this).balance;
    }

    // Direct ETH deposits are also accepted
    receive() external payable {
        deposit();
    }
}

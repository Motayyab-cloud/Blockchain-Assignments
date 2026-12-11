// SPDX-License-Identifier: MIT
pragma solidity >=0.7.0 <0.9.0;

contract FundMe {
    // Mapping to track the funds contributed by each address
    mapping(address => uint256) public addressToAmountFunded;

    // Array to keep track of all funders' addresses
    address[] public funders;

    // Owner of the contract
    address public owner;

    constructor() {
        owner = msg.sender;
    }

    /**
     * @dev Allows users to deposit funds into the contract.
     * Requires the sent value to be strictly greater than 0.1 Ether.
     */
    function deposit() public payable {
        // Condition: message.value must be greater than 0.1 ether
        require(msg.value > 0.1 ether, "You need to spend more ETH! Minimum is 0.1 ether.");
        
        // Update mapping and funders list
        if (addressToAmountFunded[msg.sender] == 0) {
            funders.push(msg.sender);
        }
        addressToAmountFunded[msg.sender] += msg.value;
    }

    /**
     * @dev Allows the owner to withdraw all funds from the contract.
     */
    function withdraw() public {
        require(msg.sender == owner, "Only the owner can withdraw funds");
        
        // Transfer all contract balance to the owner
        (bool success, ) = payable(msg.sender).call{value: address(this).balance}("");
        require(success, "Withdrawal failed");
    }
}

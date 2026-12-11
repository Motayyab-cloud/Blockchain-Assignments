
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract ValueStorage {

    // State variable
    uint256 public storedValue;

    // Event
    event ValueChanged(
        uint256 oldValue,
        uint256 newValue,
        address updatedBy
    );

    // Update stored value
    function updateValue(uint256 _newValue) public {

        uint256 oldValue = storedValue;

        storedValue = _newValue;

        emit ValueChanged(
            oldValue,
            _newValue,
            msg.sender
        );
    }

    // Read stored value
    function getValue() public view returns (uint256) {
        return storedValue;
    }
}

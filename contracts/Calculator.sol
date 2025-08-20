// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

// Visibility Types

// public --> function available to use publicly
// internal --> can be use within contracts and other inheriting contracts
// external --> can be accessed from external contracts or accounts why not public ? to save some gas fees we use external which tell that this function will used for external accounts like metamask only

contract Calculator {
    uint256 public result = 0;

    // because add is marked as external it cannot be used within the code I cannot call this function anywhere in code
    function add(uint256 num) external {
        result += num;
    }

    // because this is marked as internal I cannot access this function outside of the code
    function sub(uint256 num) internal {
        result -= num;
    }

    // public -> can be accessed outsidee of the code and within the code as well
    function multiply(uint256 num) public {
        result *= num;
    }

    function divide(uint256 num) public {
        result /= num;
    }

    function getBalance() public view returns (uint256) {
        return result;
    }
}

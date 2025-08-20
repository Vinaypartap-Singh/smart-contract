// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.0;

contract Loops {
    address public owner;

    constructor() {
        owner = msg.sender;
    }

    function countUp(uint limit) public pure returns (uint) {
        uint sum = 0;
        for (uint i = 0; i < limit; i++) {
            sum += 1;
        }
        return sum;
    }
}

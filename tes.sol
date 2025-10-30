// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract SimplePayment {
    address public owner;

    constructor() {
        owner = msg.sender;
    }

    function transfer(address payable _to) public payable {
        require(msg.sender == owner, "Hanya pemilik yang dapat mengirim");
        _to.transfer(msg.value);
    }
}

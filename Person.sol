// SPDX-License-Identifier: GPL-3.0
pragma solidity ^0.8.20;

contract Person{
    string name;
    uint age;

    function setDetails(string memory _name, uint _age) public {
   name=_name;
   age=_age;
    }
}


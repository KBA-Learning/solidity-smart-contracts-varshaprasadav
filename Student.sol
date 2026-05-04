// SPDX-License-Identifier: GPL-3.0
pragma solidity ^0.8.20;

import "./Person.sol";


contract Student is Person{
    uint studentId;

    function StudentId(uint _studentId)public{
        studentId=_studentId;
    }

 function getStudentDetails() public view returns(string memory, uint, uint) {
        return (name, age, studentId);
    }
}

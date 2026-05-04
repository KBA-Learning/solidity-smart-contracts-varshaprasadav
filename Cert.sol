// SPDX-License-Identifier: GPL-3.0
pragma solidity ^0.8.20;

contract Cert{
    struct certificate{
        string name;
        string course;
        string grade;
        string date;
    }
    mapping ( uint => certificate)public Certificates;

    address admin;

    constructor(){
        admin=msg.sender;
    }

    modifier onlyAdmin{
               require(msg.sender==admin,"Only admin can issue certificates");
               _;
 
    }

    function issue(uint256 _id,string memory _name,string memory _course,string memory _grade,string memory _date) public onlyAdmin {
        // require(msg.sender==admin,"Only admin can issue certificates");
        Certificates[_id]=certificate(_name,_course,_grade,_date);
    }


// function retrieve(uint256 _id) public view returns (certificate memory){
//     return Certificates[_id];
// }

}

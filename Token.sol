// SPDX-License-Identifier: GPL-3.0
pragma solidity ^0.8.20;

contract Token{
    mapping (uint =>address) tokenOwnership;
    uint tokenID=0;

    function mintToken() public returns(uint){
        tokenID++;
        tokenOwnership[tokenID]=msg.sender;
        return tokenID;
    }

    function getTokenOwner(uint _tokenID)public view returns(address){
        return tokenOwnership[_tokenID];
    }

    function changeOwner(uint _tokenID, address _newOwner)public{
        tokenOwnership[_tokenID]=_newOwner;
    }

    function buyToken(uint _tokenID)public virtual payable {
        changeOwner(_tokenID,msg.sender);
    }

}
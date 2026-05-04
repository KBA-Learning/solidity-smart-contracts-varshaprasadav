// SPDX-License-Identifier: GPL-3.0
pragma solidity ^0.8.20;

import "./Token.sol";

contract BookToken is Token{
    struct Book{
        string title;
        uint price;
    }

mapping(uint=>Book) bookToken;

function createBookToken(string memory _title, uint _price) public returns (uint){
    uint tokenid=mintToken();
    bookToken[tokenid].title=_title;
        bookToken[tokenid].price=_price;

    return tokenid;
}

function buyBook(uint _tokenId) public payable{
require(msg.value==bookToken[_tokenId].price,"Insufficient Funds");
changeOwner(_tokenId,msg.sender);

}

function getBookToken(uint _tokenId)public view returns (Book memory book,address owner){
    return(bookToken[_tokenId],tokenOwnership[_tokenId]);
}

function buyToken(uint _tokenId) public payable override {
    require(msg.value==bookToken[_tokenId].price,"Insufficient Funds");
    changeOwner(_tokenId,msg.sender);
} 
}
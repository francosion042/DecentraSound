//SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "@openzeppelin/contracts/token/ERC1155/ERC1155.sol";

/**
* @dev A colection contract, which inherits the Erc1155 contract is, in the music sense, an Album
**/

contract Collection is ERC1155 {
    // Variables
    string public name;
    string public symbol;

    mapping(uint256 => uint256) private _maxTokenSupply;
    mapping(uint256 => uint256) private _currentTokenSupply;
    mapping(uint256 => uint256) private _priceOfToken;

    constructor (string memory _name, string memory _symbol, string memory _tokenUrl) ERC1155(_tokenUrl) {
        name = _name;
        symbol = _symbol;

    }

}
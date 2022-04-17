//SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "@openzeppelin/contracts/token/ERC1155/ERC1155.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/utils/Counters.sol";

/**
* @dev An Album contract, which inherits the ERC1155 contract is, in the music sense, an Album can have many songs
**/

contract Album is ERC1155, Ownable {
    /**
    * @dev Events:
    **/

    struct Artist {
        address artist;
        string name;
        string country;
    }

    /**
    * @dev Variables
    **/
    string public name;
    string public symbol;

    Artist public artist;

    uint256 private _numberOfSongs = 0;

    // a mapping of the song(token) ID to the supply count
    mapping(uint256 => uint256) private _maxSongSupply;
    mapping(uint256 => uint256) private _currentSongSupply;
    mapping(uint256 => uint256) private _priceOfSong;

    constructor 
    (
    
    string memory _name, 
    string memory _symbol, 
    address _artist, 
    string memory _artistName, 
    string memory _artistCountry, 
    string memory _albumUrl

    ) 
    ERC1155(_albumUrl) {
        name = _name;
        symbol = _symbol;

        artist = Artist({artist: _artist, name: _artistName, country: _artistCountry});

    }

    /**
    * @dev Functions
    * @param _songId the ID of the song in the Album metadata
    * @param _maxSupply total number of suply you want to mint for the song
    * @param _price the base price of the song
    **/
    function tokenifySong (
        uint256 _songId, 
        uint256 _maxSupply, 
        uint256 _price
        ) public onlyOwner 
    {
        
    }

    

}
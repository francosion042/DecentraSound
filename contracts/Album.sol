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

    /**
    * @dev Structures:
    **/
    struct Artist {
        address account;
        string name;
        string country;
    }

    struct Song {
        uint256 price;
        uint256 maximumSupply;
        uint256 currentSupply;
    }

    /**
    * @dev Variables
    **/
    string public name;
    string public symbol;

    Artist public artist;

    uint256 public numberOfSongs;

    // a mapping of the song(token) ID to the Song
    mapping(uint256 => Song) public songs;
    

    constructor 
    (
    
    string memory _name, 
    string memory _symbol, 
    address _artistAddress, 
    string memory _artistName, 
    string memory _artistCountry, 
    string memory _albumUrl

    ) 
    ERC1155(_albumUrl) {
        name = _name;
        symbol = _symbol;

        artist = Artist({account: _artistAddress, name: _artistName, country: _artistCountry});

    }

    /**
    * @dev Modifiers:
    **/
    modifier onlyArtist () {
        require(msg.sender == artist.account, "Only the Artist of this Album can call this Function");
        _;
    }

    modifier songExists (uint256 _songId) {
        require(songs[_songId].maximumSupply > 0, "Song does not exist");
        _;
    }

    /**
    * @dev Function: 
    * @param _songId the ID of the song in the Album metadata
    * @param _maxSupply total number of suply you want to mint for the song
    * @param _price the base price of the song
    **/
    function tokenifySong (
        uint256 _songId, 
        uint256 _maxSupply, 
        uint256 _price
        ) public onlyArtist
    {
        songs[_songId] = Song({price: _price, maximumSupply: _maxSupply, currentSupply: 0});

        numberOfSongs += 1;
    }

    /**
    * @dev Function: for the artist to bring the song to live on the blockchain
    * @param _songId the ID of the song in the Album metadata
    * @param _amount number you want to mint for the song
    **/
    function mint (
        uint256 _songId, 
        uint256 _amount
    ) public onlyArtist songExists(_songId) 
    {
        require(songs[_songId].currentSupply + _amount <= songs[_songId].maximumSupply, "You cannot mint more than the maximum supply");

        songs[_songId].currentSupply += _amount;
        _mint(msg.sender, _songId, _amount, "");
    }

}
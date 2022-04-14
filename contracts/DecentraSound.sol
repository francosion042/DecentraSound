//SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.0;

import "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol";
import "@openzeppelin/contracts-upgradeable/proxy/utils/UUPSUpgradeable.sol";
import "@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol";

contract DecentraSound is Initializable, UUPSUpgradeable, OwnableUpgradeable {
    struct Collection {
        address collectionContract;
        uint256 createdAt;

    }
    mapping(uint256 => Collection) public collections;

    function initialize () public initializer {
        __Ownable_init();
    }

    function _authorizeUpgrade(address newImplementation) internal override onlyOwner {}

}
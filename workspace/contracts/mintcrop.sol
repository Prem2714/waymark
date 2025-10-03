// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/access/Ownable.sol";

contract MintCrop is Ownable {
    
    struct CropBatch {
        uint256 id;
        address farmer;
        string cropType;
        string variety;
        uint256 quantity;
        uint256 plantingDate;
        uint256 expectedHarvestDate;
        string farmLocation;
        bool isRegistered;
    }

    uint256 private nextBatchId;
    mapping(uint256 => CropBatch) public cropBatches;

    event CropBatchRegistered(
        uint256 indexed batchId,
        address indexed farmer,
        string cropType,
        uint256 quantity
    );

    constructor() Ownable(msg.sender) {
        nextBatchId = 1;
    }

    function registerCropBatch(
        string memory _cropType,
        string memory _variety,
        uint256 _quantity,
        uint256 _plantingDate,
        uint256 _expectedHarvestDate,
        string memory _farmLocation
    ) public {
        uint256 batchId = nextBatchId++;
        
        cropBatches[batchId] = CropBatch({
            id: batchId,
            farmer: msg.sender,
            cropType: _cropType,
            variety: _variety,
            quantity: _quantity,
            plantingDate: _plantingDate,
            expectedHarvestDate: _expectedHarvestDate,
            farmLocation: _farmLocation,
            isRegistered: true
        });

        emit CropBatchRegistered(batchId, msg.sender, _cropType, _quantity);
    }

    function getBatchCount() public view returns (uint256) {
        return nextBatchId - 1;
    }
}

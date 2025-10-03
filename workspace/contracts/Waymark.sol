// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Waymark {

    // --- State Variables ---

    enum UserRole { NONE, FARMER, DEALER }

    struct Farmer {
        address walletAddress;
        string name;
        string mobile;
        string aadhar;
        string email;
        string kissanId;
        string location;
        bool isRegistered;
    }

    struct Dealer {
        address walletAddress;
        string name;
        string email;
        string aadhar;
        bool isRegistered;
    }

    struct CropBatch {
        bytes32 id;
        address farmerAddress;
        string cropType;
        string variety;
        uint256 quantity; // in kg
        uint256 harvestDate; // Unix timestamp
        bool isRegistered;
    }

    mapping(address => Farmer) public farmers;
    mapping(address => Dealer) public dealers;
    mapping(address => UserRole) public userRoles;
    mapping(address => bool) public isUserRegistered;
    mapping(bytes32 => CropBatch) public cropBatches;

    // --- Events ---

    event FarmerRegistered(address indexed walletAddress, string name, string location);
    event DealerRegistered(address indexed walletAddress, string name);
    event CropBatchRegistered(
        bytes32 indexed batchId,
        address indexed farmerAddress,
        string cropType,
        uint256 quantity,
        uint256 harvestDate
    );

    // --- Modifiers ---

    modifier onlyFarmer() {
        require(userRoles[msg.sender] == UserRole.FARMER, "Only registered farmers can perform this action.");
        _;
    }

    // --- User Registration Functions ---

    function registerFarmer(
        string memory _name,
        string memory _mobile,
        string memory _aadhar,
        string memory _email,
        string memory _kissanId,
        string memory _location
    ) public {
        require(!isUserRegistered[msg.sender], "User is already registered.");

        farmers[msg.sender] = Farmer(
            msg.sender,
            _name,
            _mobile,
            _aadhar,
            _email,
            _kissanId,
            _location,
            true
        );
        userRoles[msg.sender] = UserRole.FARMER;
        isUserRegistered[msg.sender] = true;

        emit FarmerRegistered(msg.sender, _name, _location);
    }

    function registerDealer(
        string memory _name,
        string memory _email,
        string memory _aadhar
    ) public {
        require(!isUserRegistered[msg.sender], "User is already registered.");

        dealers[msg.sender] = Dealer(
            msg.sender,
            _name,
            _email,
            _aadhar,
            true
        );
        userRoles[msg.sender] = UserRole.DEALER;
        isUserRegistered[msg.sender] = true;

        emit DealerRegistered(msg.sender, _name);
    }

    // --- Crop Batch Registration Function ---

    function registerCropBatch(
        bytes32 _id,
        string memory _cropType,
        string memory _variety,
        uint256 _quantity,
        uint256 _harvestDate
    ) public onlyFarmer {
        require(!cropBatches[_id].isRegistered, "This batch ID is already registered.");

        cropBatches[_id] = CropBatch({
            id: _id,
            farmerAddress: msg.sender,
            cropType: _cropType,
            variety: _variety,
            quantity: _quantity,
            harvestDate: _harvestDate,
            isRegistered: true
        });

        emit CropBatchRegistered(_id, msg.sender, _cropType, _quantity, _harvestDate);
    }


    // --- Getter Functions ---

    function getFarmer(address _walletAddress) public view returns (Farmer memory) {
        return farmers[_walletAddress];
    }

    function getDealer(address _walletAddress) public view returns (Dealer memory) {
        return dealers[_walletAddress];
    }

    function getUserRole(address _walletAddress) public view returns (UserRole) {
        return userRoles[_walletAddress];
    }

    function getCropBatch(bytes32 _id) public view returns (CropBatch memory) {
        return cropBatches[_id];
    }
}

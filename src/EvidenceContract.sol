// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract EvidenceContract {
    address public owner;

    struct EvidenceFile {
        uint id;
        string caseIdentifier;
        string fileCid;
        string fileName;
        string fileType;
        address uploader;
        uint timestamp;
    }

    mapping(uint => EvidenceFile) public evidenceFiles;
    uint public evidenceCount;

    event EvidenceUploaded(uint id, string caseIdentifier, string fileCid);

    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can call this function");
        _;
    }

    constructor() {
        owner = msg.sender;
    }

    function uploadEvidence(
        string memory _caseIdentifier,
        string memory _fileCid,
        string memory _fileName,
        string memory _fileType
    ) public onlyOwner {
        evidenceCount++;
        
        evidenceFiles[evidenceCount] = EvidenceFile({
            id: evidenceCount,
            caseIdentifier: _caseIdentifier,
            fileCid: _fileCid,
            fileName: _fileName,
            fileType: _fileType,
            uploader: msg.sender,
            timestamp: block.timestamp
        });

        emit EvidenceUploaded(evidenceCount, _caseIdentifier, _fileCid);
    }

    function getEvidence(uint _id) public view returns (EvidenceFile memory) {
        return evidenceFiles[_id];
    }

    function getEvidenceCount() public view returns (uint) {
        return evidenceCount;
    }
}

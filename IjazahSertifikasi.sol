pragma solidity ^0.8.0;

contract IjazahSertifikasi {
    address public issuer;

    struct Credential {
        string hashIjazah;
        string cidIPFS;
        uint256 timestamp;
        bool isValid;
    }

    mapping(string => Credential) private credentials;

    constructor() { issuer = msg.sender; }

    function issueCredential(address pemilik,
        string memory hashIjazah,
        string memory cidIPFS) public {
        require(msg.sender == issuer, "Not authorized");
        credentials[hashIjazah] = Credential(hashIjazah,
            cidIPFS, block.timestamp, true);
    }

    function verifyCredential(string memory hashIjazah)
        public view returns (bool) {
        return credentials[hashIjazah].isValid;
    }

    function revokeCredential(string memory hashIjazah) public {
        require(msg.sender == issuer, "Not authorized");
        credentials[hashIjazah].isValid = false;
    }
}

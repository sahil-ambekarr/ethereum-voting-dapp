pragma solidity ^0.8.9;


import "@openzeppelin/contracts/utils/Counters.sol";
import "hardhat/console.sol";

contract VotingContract {
    using Counters for Counters.Counter;

    Counters.Counter public _voterId;
    Counters.Counter public _candidateId;

    address public electionCommission;

    struct Candidate {
        uint id;
        string name;
        string age;
        string image;
        string ipfs;
        string[] agendas;
        uint voteCount;
        address _address;
    }
    
    struct Voter {
        uint256 voter_voterId;
        string voter_name;
        string voter_image;
        address voter_address;
        string voter_ipfs;
        uint256 voter_allowed;
        bool voter_voted;
        uint256 voter_vote;
    }

    Candidate[] public candidates;
    uint public NOTAVotes;
    mapping(address => Voter) public voters;
    mapping(address => bool) public hasRecalled;
    mapping(address => Candidate) public candidateMapping;
    
    event CandidateCreated(uint indexed candidateId, string name, string[] agendas);
    event Voted(address indexed voter, uint indexed candidateId);
    event VoteRecalled(address indexed voter);
    
    modifier onlyElectionCommission() {
        require(msg.sender == electionCommission, "Only Election Commission can perform this action");
        _;
    }
    
    constructor() {
        electionCommission = msg.sender;
    }
    
    function addCandidate(address _address, string memory _name, string memory _age, string memory _image, string memory _ipfs, string[] memory _agendas) public onlyElectionCommission {
        _candidateId.increment();
        uint256 idNumber = _candidateId.current();
        
        Candidate storage candidate = candidateMapping[_address];
        candidate.id = idNumber;
        candidate.name = _name;
        candidate.age = _age;
        candidate.image = _image;
        candidate.ipfs = _ipfs;
        candidate.agendas = _agendas;
        candidate.voteCount = 0;
        candidate._address = _address;
        
        candidates.push(candidate);
        
        emit CandidateCreated(candidate.id, _name, _agendas);
    }
    
    function vote(uint _candidateId) public {
        require(!voters[msg.sender].voter_voted, "Already voted");
        require(_candidateId < candidates.length || _candidateId == 999, "Invalid candidate ID");
        
        if (_candidateId == 999) {
            NOTAVotes++;
        } else {
            candidates[_candidateId].voteCount++;
        }
        
        voters[msg.sender].voter_voted = true;
        voters[msg.sender].voter_vote = _candidateId;
        
        emit Voted(msg.sender, _candidateId);
    }
    
    function recallVote() public {
        require(voters[msg.sender].voter_voted, "You haven't voted yet");
        require(!hasRecalled[msg.sender], "Vote already recalled");
        
        uint voteIndex = voters[msg.sender].voter_vote;
        if (voteIndex == 999) {
            NOTAVotes--;
        } else {
            candidates[voteIndex].voteCount--;
        }
        
        hasRecalled[msg.sender] = true;
        delete voters[msg.sender];
        
        emit VoteRecalled(msg.sender);
    }
    
    function getCandidates() public view returns (Candidate[] memory) {
        return candidates;
    }
}

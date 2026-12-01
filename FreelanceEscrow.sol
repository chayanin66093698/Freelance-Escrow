
 // SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

contract FreelanceEscrow {

    address public admin;
    uint256 public jobCount;

    enum Status {
        Created,
        Funded,
        Submitted,
        Completed,
        Disputed,
        Refunded
    }

    struct Job {
        uint256 id;
        string projectName;
        string description;
        address client;
        address freelancer;
        uint256 payment;
        uint256 deadline;
        string workURL;
        Status status;
    }

    mapping(uint256 => Job) public jobs;

    event JobCreated(uint256 indexed id);
    event PaymentDeposited(uint256 indexed id, uint256 amount);
    event WorkSubmitted(uint256 indexed id, string workURL);
    event PaymentReleased(uint256 indexed id, uint256 amount);
    event DisputeOpened(uint256 indexed id);
    event DisputeResolved(uint256 indexed id, bool payFreelancer);

    constructor() {
        admin = msg.sender;
    }

    modifier validJob(uint256 id) {
        require(id > 0 && id <= jobCount, "Job not found");
        _;
    }

    // 1. Create Contract
    function createContract(
        string memory projectName,
        string memory description,
        uint256 payment,
        uint256 deadline,
        address freelancer
    ) external {
        require(payment > 0, "Invalid payment");
        require(deadline > block.timestamp, "Invalid deadline");
        require(freelancer != address(0), "Invalid address");

        jobCount++;

        jobs[jobCount] = Job(
            jobCount,
            projectName,
            description,
            msg.sender,
            freelancer,
            payment,
            deadline,
            "",
            Status.Created
        );

        emit JobCreated(jobCount);
    }

    // 2. Deposit Payment
    function depositPayment(uint256 id)
        external payable validJob(id)
    {
        Job storage job = jobs[id];

        require(msg.sender == job.client, "Only client");
        require(job.status == Status.Created, "Invalid status");
        require(msg.value == job.payment, "Incorrect amount");

        job.status = Status.Funded;

        emit PaymentDeposited(id, msg.value);
    }

    // 3. Submit Work
    function submitWork(
        uint256 id,
        string memory workURL
    ) external validJob(id) {
        Job storage job = jobs[id];

        require(msg.sender == job.freelancer, "Only freelancer");
        require(job.status == Status.Funded, "Invalid status");
        require(bytes(workURL).length > 0, "Empty URL");

        job.workURL = workURL;
        job.status = Status.Submitted;

        emit WorkSubmitted(id, workURL);
    }

    // 4. Approve and Release Payment
    function approveWork(uint256 id)
        external validJob(id)
    {
        Job storage job = jobs[id];

        require(msg.sender == job.client, "Only client");
        require(job.status == Status.Submitted, "Invalid status");

        job.status = Status.Completed;

        (bool success, ) = payable(job.freelancer).call{
            value: job.payment
        }("");

        require(success, "Payment failed");

        emit PaymentReleased(id, job.payment);
    }

    // 5. Open Dispute
    function openDispute(uint256 id)
        external validJob(id)
    {
        Job storage job = jobs[id];

        require(
            msg.sender == job.client ||
            msg.sender == job.freelancer,
            "Not authorized"
        );

        require(
            job.status == Status.Funded ||
            job.status == Status.Submitted,
            "Invalid status"
        );

        job.status = Status.Disputed;

        emit DisputeOpened(id);
    }

    // Resolve Dispute
    function resolveDispute(
        uint256 id,
        bool payFreelancer
    ) external validJob(id) {
        require(msg.sender == admin, "Only admin");

        Job storage job = jobs[id];

        require(
            job.status == Status.Disputed,
            "No active dispute"
        );

        address recipient;

        if (payFreelancer) {
            job.status = Status.Completed;
            recipient = job.freelancer;
        } else {
            job.status = Status.Refunded;
            recipient = job.client;
        }

        (bool success, ) = payable(recipient).call{
            value: job.payment
        }("");

        require(success, "Transfer failed");

        emit DisputeResolved(id, payFreelancer);
    }

    // 6. Transaction Tracking
    function getJob(uint256 id)
        external view validJob(id)
        returns (Job memory)
    {
        return jobs[id];
    }

    function getBalance()
        external view returns (uint256)
    {
        return address(this).balance;
    }
}

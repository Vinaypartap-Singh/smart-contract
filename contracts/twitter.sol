// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.0;

contract Twitter {
    // events are like notification when a function complete it's work we can send events

    address public owner;

    constructor() {
        owner = msg.sender;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Your are not allowed to change");
        _;
    }

    function changeOwner() public onlyOwner {
        owner = msg.sender;
    }

    uint16 public MAX_TWEET_LENGTH = 280;

    function changeTweetLength(uint16 newTweetLength) public onlyOwner {
        MAX_TWEET_LENGTH = newTweetLength;
    }

    function getTotalLikes(address _author) external view returns (uint) {
        uint totalLikes;

        for (uint i = 0; i < tweets[_author].length; i++) {
            // here [i] stands for index like in map method in js
            totalLikes += tweets[_author][i].likes;
        }

        return totalLikes;
    }

    // Add Struct
    struct Tweet {
        uint256 id;
        address author;
        string content;
        uint256 timestamp;
        uint256 likes;
    }

    event NewTweetEvent(
        uint256 indexed id,
        address indexed author,
        string content,
        uint256 timestamp,
        uint256 likes
    );

    event TweetLiked(
        address liker,
        address tweetAuthor,
        uint256 tweetId,
        uint256 newLikeCount
    );

    // map user to tweet. What is mapping

    // mapping is the key and value
    mapping(address => Tweet[]) public tweets;

    function createTweet(string memory _tweet) public {
        // tweet length less than equal 280

        // here 1 bytes = 1 character we type
        require(
            bytes(_tweet).length <= MAX_TWEET_LENGTH,
            "Tweet is toooo long bruhhh!!!"
        );
        // tweets[address of sender here] = _tweets; // address is a key and _tweets is the value of that address
        Tweet memory newTweet = Tweet({
            id: tweets[msg.sender].length,
            author: msg.sender,
            content: _tweet,
            timestamp: block.timestamp,
            likes: 0
        });
        tweets[msg.sender].push(newTweet);

        emit NewTweetEvent(
            tweets[msg.sender].length,
            msg.sender,
            _tweet,
            block.timestamp,
            0
        );
    }

    function likeTweet(uint256 id, address author) external {
        require(tweets[author][id].id == id, "TWEET DOES NOT EXIST");
        tweets[author][id].likes++;
        emit TweetLiked(msg.sender, author, id, tweets[author][id].likes);
    }

    function unlikeTweet(uint256 id, address author) external {
        require(tweets[author][id].id == id, "TWEET DOES NOT EXIST");
        require(tweets[author][id].likes > 0, "TWEET DOES NOT EXIST");
        tweets[author][id].likes--;
    }

    function getTweet(
        address _owner,
        uint _value
    ) public view returns (Tweet memory) {
        return tweets[_owner][_value];
    }

    function getAllTweets(address _owner) public view returns (Tweet[] memory) {
        return tweets[_owner];
    }
}

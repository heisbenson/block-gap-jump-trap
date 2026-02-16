// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract BlockGapResponder {
    event BlockGapDetected(
        address caller,
        uint256 latest,
        uint256 previous,
        uint256 gap
    );

    function respondWithBlockGapAlert(
        uint256 latest,
        uint256 previous,
        uint256 gap
    ) external {
        emit BlockGapDetected(msg.sender, latest, previous, gap);
    }
}

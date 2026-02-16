// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {ITrap} from "drosera-contracts/interfaces/ITrap.sol";

contract BlockGapJumpTrap is ITrap {
    uint256 constant MAX_ALLOWED_GAP = 5;

    function collect() external view override returns (bytes memory) {
        return abi.encode(block.number);
    }

    function shouldRespond(
        bytes[] calldata data
    ) external pure override returns (bool, bytes memory) {
        if (data.length < 2 || data[0].length == 0 || data[1].length == 0) {
            return (false, bytes(""));
        }

        uint256 latest = abi.decode(data[0], (uint256));
        uint256 previous = abi.decode(data[1], (uint256));

        if (latest <= previous) {
            return (false, bytes(""));
        }

        uint256 gap = latest - previous;

        bool trigger = gap > MAX_ALLOWED_GAP;

        return
            trigger
                ? (true, abi.encode(latest, previous, gap))
                : (false, bytes(""));
    }
}

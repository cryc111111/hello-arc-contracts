// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Counter} from "../src/Counter.sol";

contract CounterScript {
    function deploy() external returns (Counter) {
        return new Counter();
    }
}

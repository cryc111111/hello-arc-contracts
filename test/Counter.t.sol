// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Counter} from "../src/Counter.sol";

contract CounterTest {
    Counter internal counter;

    function setUp() public {
        counter = new Counter();
    }

    function testInitialNumberIsZero() public view {
        require(counter.number() == 0, "initial number is not zero");
    }

    function testSetNumber() public {
        counter.setNumber(42);
        require(counter.number() == 42, "setNumber failed");
    }

    function testIncrement() public {
        counter.increment();
        require(counter.number() == 1, "increment failed");
    }
}

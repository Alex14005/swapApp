// SPD-License-Identifier: MIT

pragma solidity ^0.8.33;

import "forge-std/Test.sol";
import "../src/SwapApp.sol";

contract SwappAppTest is Test {

    SwapApp app;
    address uniswapV2SwappRouterAddres = // Direccion swap

    function setUp() public {
        app = new SwapApp(); //swap direction
    }

    function testHasBeenFeployedCorrectly() public {
        assert (app.V2Router02Address() == uniswapV2SwappRouterAddres);
    }
}
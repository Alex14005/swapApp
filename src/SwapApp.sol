// SPD-License-Identifier: MIT

pragma solidity ^0.8.33;

import "./interfaces/IV2Router02.sol";
import "../lib/openzeppelin-contracts/contracts/token/ERC20/IERC20.sol";
import "../lib/openzeppelin-contracts/contracts/token/ERC20/utils/SafeERC20.sol";

contract SwapApp {
    using SafeERC20 for IERC20;

    address public V2Router02Address

    event swapTokens(address tokenIn, address tokenOut, uint256 amountIn, uint256 amountOut);

    constructor(address V2Router02Address_) {
        V2Router02 = V2Router02Address_;
    }

    function swapTokens(uint256 amountInt_, uint256 amountOutMin_, address[] memory path_, uint256 deadline_) external {    

        IERC20(path_[0].safeTransferFrom(msg.sender, address(this), amountInt_));

        IERC20(path_[0]).safeApprove(V2Router02Address, amountInt_);
        
        uint[] memory amountsOuts = IV2Router02(V2Router02Address).swapExactTokensForTokens(amountInt_, amountOutMin_, path_, msg.sender, deadline_);

        emit swapTokens(path_[0], path_[path_.length - 1], amountInt_, amountsOuts.length - 1);
    } 
}
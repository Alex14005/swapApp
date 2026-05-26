// SPD-License-Identifier: MIT

pragma solidity ^0.8.33;

interface IV2Router02 {
    
    function swapExactTokensForTokens(
        uint amountInt,
        uint amountOutMin, // Minimo posible en monto de salida, para no perder dinero
        address[] calldata path, //cadedna de pools, para hacer el swap
        address to,
        uint deadline // Maximo posible que aceptamos de tiempo
    ) external return int(uint[] memory amounts);

}
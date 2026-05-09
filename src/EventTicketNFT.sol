 // SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {ERC721} from "openzeppelin-contracts/contracts/token/ERC721/ERC721.sol";
import {IERC20} from "openzeppelin-contracts/contracts/token/ERC20/IERC20.sol";

contract EventTicketNFT is ERC721 {
    uint256 public maxSupply = 1000;
    uint256 public priceInEth = 0.01 ether;
    uint256 public ticketPerWalletLimit = 3;

    uint256 public totalMinted;

    IERC20 public paymentToken;
    bool public useERC20;

    mapping(address => uint256) public walletMintCount;

    constructor(address _token, bool _useErc20)
        ERC721("EventTicketNFT", "ETICKET")
    {
        paymentToken = IERC20(_token);
        useERC20 = _useErc20;
    }

    function mintTicket(uint256 quantity) external payable {
        require(quantity > 0, "Invalid quantity");
        require(totalMinted + quantity <= maxSupply, "Sold out");
        require(
            walletMintCount[msg.sender] + quantity <= ticketPerWalletLimit,
            "Wallet limit reached"
        );

        if (useERC20) {
            uint256 cost = priceInEth * quantity;
            require(
                paymentToken.transferFrom(msg.sender, address(this), cost),
                "ERC20 failed"
            );
        } else {
            require(msg.value == priceInEth * quantity, "Wrong ETH sent");
        }

        for (uint256 i = 0; i < quantity; i++) {
            totalMinted++;
            walletMintCount[msg.sender]++;
            _safeMint(msg.sender, totalMinted);
        }
    }

    // FIXED withdraw (no deprecated transfer)
    function withdraw() external {
        (bool success, ) = payable(msg.sender).call{
            value: address(this).balance
        }("");
        require(success, "Withdraw failed");
    }
}
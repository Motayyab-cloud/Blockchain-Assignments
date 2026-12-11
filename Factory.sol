
 // SPDX-License-Identifier: MIT
 pragma solidity ^0.8.20;

 import "./customtoken.sol";
 import "./customNFT.sol";
 import "./TokenToNFT1.sol";

 contract TokenFactory {

     struct TokenSet {
         address creator;
         address tokenAddress;
         address nftAddress;
         address marketplaceAddress;
     }

     TokenSet[] public tokenSets;

     event TokenSetCreated(
         address indexed creator,
         address tokenAddress,
         address nftAddress,
         address marketplaceAddress
     );

     function createTokenSet(
         string memory tokenName,
         string memory tokenSymbol,
         uint8 decimalCount,
         uint256 initialSupply,
         string memory nftName,
         string memory nftSymbol,
         uint256 nftPrice,
         string memory metadataURI
     )
         external
         returns (
             address tokenAddress,
             address nftAddress,
             address marketplaceAddress
         )
     {
         require(decimalCount <= 18, "Decimals too high");
         require(nftPrice > 0, "Invalid price");

         CustomERC20 token = new CustomERC20(
             tokenName,
             tokenSymbol,
             decimalCount,
             initialSupply,
             msg.sender
         );

         CustomNFT nft = new CustomNFT(
             nftName,
             nftSymbol
         );

         TokenToNFT marketplace = new TokenToNFT(
             address(token),
             address(nft),
             decimalCount,
             nftPrice,
             metadataURI
         );

         nft.transferOwnership(address(marketplace));

         tokenAddress = address(token);
         nftAddress = address(nft);
         marketplaceAddress = address(marketplace);

         tokenSets.push(
             TokenSet(
                 msg.sender,
                 tokenAddress,
                 nftAddress,
                 marketplaceAddress
             )
         );

         emit TokenSetCreated(
             msg.sender,
             tokenAddress,
             nftAddress,
             marketplaceAddress
         );
     }

     function getTotalTokenSets()
         external
         view
         returns (uint256)
     {
         return tokenSets.length;
     }
 }

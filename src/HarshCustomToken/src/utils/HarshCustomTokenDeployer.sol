// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

import {HarshCustomTokenToken} from "../HarshCustomTokenToken.sol";
import {IHarshCustomToken} from "../interfaces/IHarshCustomToken.sol";

/// @notice HarshCustomToken Token Launcher
library HarshCustomTokenDeployer {
    function deployToken(IHarshCustomToken.TokenConfig memory tokenConfig, uint256 supply)
        external
        returns (address tokenAddress)
    {
        HarshCustomTokenToken token = new HarshCustomTokenToken{
            salt: keccak256(abi.encode(tokenConfig.tokenAdmin, tokenConfig.salt))
        }(
            tokenConfig.name,
            tokenConfig.symbol,
            supply,
            tokenConfig.tokenAdmin,
            tokenConfig.image,
            tokenConfig.metadata,
            tokenConfig.context,
            tokenConfig.originatingChainId
        );
        tokenAddress = address(token);
    }
}

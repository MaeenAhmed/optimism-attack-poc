// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/**
 * @title IL1StandardBridge
 * @notice This interface represents the L1 Standard Bridge contract, which is used to bridge
 * assets from L1 to L2. We only need the function we are calling for the attack.
 */
interface IL1StandardBridge {
    /**
     * @notice Deposits ERC20 tokens from L1 to L2.
     * @param _l1Token The L1 address of the token.
     * @param _l2Token The L2 address of the token.
     * @param _to The address to receive the tokens on L2.
     * @param _amount The amount of tokens to deposit.
     * @param _l2Gas The amount of gas to purchase for the L2 transaction.
     * @param _data The data to pass to the L2 transaction.
     */
    function depositERC20(
        address _l1Token,
        address _l2Token,
        address _to,
        uint256 _amount,
        uint32 _l2Gas,
        bytes calldata _data
    ) external;
}

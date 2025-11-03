#!/bin/bash
CONTRACT="0x432434990398909211C261d4Ae705E10D376d371"
USER="0xdb33f5d79d4a64ca62c8d03947a51d47d14aafb8"
RPC_URL="https://zetachain-athens-evm.blockpi.network/v1/rpc/public"

echo "📊 Contract State:"
echo "Total Deposits: $(cast call $CONTRACT "totalDeposits()(uint256)" --rpc-url $RPC_URL)"
echo "Your Deposits: $(cast call $CONTRACT "userDeposits(address)(uint256)" $USER --rpc-url $RPC_URL)"
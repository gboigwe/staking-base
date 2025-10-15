# Simple Staking Contract - Dev3Pack Challenge

My first smart contract deployed on Base!

## What This Contract Does

Users can:
- Stake ETH (deposit it into the contract)
- Withdraw their ETH anytime
- Check their balance

## How to Deploy

### Step 1: Set Up Your Environment

1. Copy `.env.example` to `.env`:
```bash
cp .env.example .env
```

2. Edit `.env` and add your wallet's private key:
   - Open MetaMask
   - Click the 3 dots > Account Details > Show Private Key
   - Copy and paste it into `.env`
   - **NEVER share your private key with anyone!**

### Step 2: Get Test ETH on Base Sepolia

1. Go to [Base Sepolia Faucet](https://www.coinbase.com/faucets/base-ethereum-goerli-faucet)
2. Or use [Superchain Faucet](https://app.optimism.io/faucet)
3. Get some test ETH to pay for deployment

### Step 3: Deploy to Base Sepolia (Testnet)

```bash
npx hardhat run scripts/deploy.js --network baseSepolia
```

Save the contract address that gets printed!

### Step 4: Deploy to Base Mainnet (Real Network)

When you're ready for the real thing:

```bash
npx hardhat run scripts/deploy.js --network base
```

## How to Use Your Contract

After deployment, you can interact with it using:
- [Base Sepolia Explorer](https://sepolia.basescan.org/)
- [Base Mainnet Explorer](https://basescan.org/)

Just paste your contract address and you can call the functions!

### Main Functions:

- `stake()` - Send ETH to stake (add value in the transaction)
- `withdraw()` - Get your ETH back
- `getMyBalance()` - Check how much you've staked
- `balances(address)` - Check anyone's balance (public variable)
- `totalStaked` - See total ETH in the contract (public variable)

## Understanding the Code

Super simple, just like a Counter or Todo app:
- When you stake, it adds to your balance
- When you withdraw, it sends your ETH back and resets your balance to 0
- That's it! Only 30 lines of code!

## Files Explained

- `contracts/SimpleStaking.sol` - The smart contract code
- `scripts/deploy.js` - Script to deploy the contract
- `hardhat.config.js` - Hardhat configuration (networks, etc.)
- `.env` - Your private key (NEVER commit this!)

## Need Help?

- [Hardhat Docs](https://hardhat.org/docs)
- [Base Docs](https://docs.base.org/)
- [Solidity Docs](https://docs.soliditylang.org/)

Good luck with the Dev3Pack challenge! 🚀

// Simple deployment script for beginners
const hre = require("hardhat");

async function main() {
  console.log("Deploying SimpleStaking contract...");

  // Get the contract to deploy
  const SimpleStaking = await hre.ethers.getContractFactory("SimpleStaking");

  // Deploy it
  const staking = await SimpleStaking.deploy();

  // Wait for it to be deployed
  await staking.waitForDeployment();

  const address = await staking.getAddress();

  console.log("SimpleStaking deployed to:", address);
  console.log("\nSave this address! You'll need it to interact with your contract.");
}

// Run the deployment
main()
  .then(() => process.exit(0))
  .catch((error) => {
    console.error(error);
    process.exit(1);
  });

import type { HardhatUserConfig } from "hardhat/config";
import "@nomicfoundation/hardhat-toolbox";
require("dotenv").config();

const { LISK_SEPOLIA_URL, PRIVATE_KEY, ETHERSCAN_API_KEY } = process.env;

// const config: HardhatUserConfig = {
//   solidity: "0.8.28",
//   networks: {
//     liskepolia: {
//       url: `${LISK_SEPOLIA_URL}`,
//       accounts: [`0x${PRIVATE_KEY}`],
//     },
//   },
//   etherscan: {
//     apiKey: `${ETHERSCAN_API_KEY}`,
//   },
// };

// export default config;

// Contract verification via Solidity Hardhat plugin
const config: HardhatUserConfig = {
  solidity: "v0.8.28", // replace if necessary
  networks: {
    "lisk-sepolia-testnet": {
      url: "https://rpc.sepolia-api.lisk.com",
    },
  },
  etherscan: {
    apiKey: {
      "lisk-sepolia-testnet": "empty",
    },
    customChains: [
      {
        network: "lisk-sepolia-testnet",
        chainId: 4202,
        urls: {
          apiURL: "https://sepolia-blockscout.lisk.com/api",
          browserURL: "https://sepolia-blockscout.lisk.com",
        },
      },
    ],
  },
};

export default config;

// npx hardhat verify --network lisk-sepolia-testnet 0x65C35B49C8aeFAC27955985932D61049e712b105
//   [...constructorArgs]

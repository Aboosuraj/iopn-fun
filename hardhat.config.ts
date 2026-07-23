import { defineConfig } from "hardhat/config";
import "@nomicfoundation/hardhat-toolbox";

export default defineConfig({
  solidity: {
    version: "0.8.28",
    settings: {
      optimizer: {
        enabled: true,
        runs: 200,
      },
    },
  },

  networks: {
    iopnTestnet: {
      type: "http",
      url: process.env.OPN_RPC_URL || "",
      accounts: process.env.PRIVATE_KEY
        ? [process.env.PRIVATE_KEY]
        : [],
    },
  },
});
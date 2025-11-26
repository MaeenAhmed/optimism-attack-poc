require("@nomicfoundation/hardhat-toolbox" );
require("dotenv").config();

/** @type import('hardhat/config').HardhatUserConfig */
module.exports = {
  solidity: "0.8.24",
  networks: {
    sepolia: {
      url: process.env.SEPOLIA_RPC_URL || "",
      accounts: [process.env.PRIVATE_KEY],
      timeout: 60000 // زدنا المهلة إلى 60 ثانية (60000ms)
      // ------------------------------------
    },
    op_sepolia: {
      url: process.env.OP_SEPOLIA_RPC_URL || "",
      accounts: [process.env.PRIVATE_KEY],
    },
  },
};

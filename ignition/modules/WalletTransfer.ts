import { buildModule } from "@nomicfoundation/hardhat-ignition/modules";

export default buildModule("WalletTransferModule", (m) => {
    const wallet = m.contract("Wallet");

    const transfer = m.contract("Transfer", [wallet]);

    m.call(wallet, "setTransfer", [transfer]);

    return { wallet, transfer };
});
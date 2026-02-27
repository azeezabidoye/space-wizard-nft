import { buildModule } from "@nomicfoundation/hardhat-ignition/modules";

export default buildModule("SpaceWizard", (m) => {
  const spaceWizardNFT = m.contract("SpaceWizardNFT");

  m.call(spaceWizardNFT, "mintNFT");

  return { spaceWizardNFT };
});

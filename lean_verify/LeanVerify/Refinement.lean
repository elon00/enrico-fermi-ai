import LeanVerify.Correctness
namespace LeanVerify
def enrico_fermi_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (enrico_fermi_aiMint enrico_fermi_aiInit 2 (2 * enrico_fermi_aiUnitCostWei)).isSome = true := by decide
example : enrico_fermi_aiMint { enrico_fermi_aiInit with locked := 2 } 1 enrico_fermi_aiUnitCostWei = none := by decide
example : enrico_fermi_aiAcceptOwner enrico_fermi_aiInit 0 = none := by decide
end LeanVerify

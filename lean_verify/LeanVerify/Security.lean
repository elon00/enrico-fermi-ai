import LeanVerify.Invariants
namespace LeanVerify
theorem enrico_fermi_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : enrico_fermi_aiMint st amt val = none := by
  simp [enrico_fermi_aiMint, hLock]

theorem enrico_fermi_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * enrico_fermi_aiUnitCostWei) : enrico_fermi_aiMint st amt val = none := by
  unfold enrico_fermi_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem enrico_fermi_ai_zero_owner_rejected (st : ContractState) :
    enrico_fermi_aiAcceptOwner st 0 = none := by
  simp [enrico_fermi_aiAcceptOwner]
end LeanVerify

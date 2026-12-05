import LeanVerify.Transitions
namespace LeanVerify
def enrico_fermi_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= enrico_fermi_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

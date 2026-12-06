import LeanVerify.Transitions
namespace LeanVerify
def paypos_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= paypos_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

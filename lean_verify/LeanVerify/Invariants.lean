import LeanVerify.Transitions
namespace LeanVerify
def shroudSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= shroudMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

import LeanVerify.Transitions
namespace LeanVerify
def storegate_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= storegate_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

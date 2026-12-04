import LeanVerify.Transitions
namespace LeanVerify
def omniwSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= omniwMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

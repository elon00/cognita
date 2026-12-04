import LeanVerify.Transitions
namespace LeanVerify
def cognitaSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= cognitaMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

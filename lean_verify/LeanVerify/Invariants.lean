import LeanVerify.Transitions
namespace LeanVerify
def liquidSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= liquidMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

import LeanVerify.Transitions
namespace LeanVerify
def gamegate_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= gamegate_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

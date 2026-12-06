import LeanVerify.Transitions
namespace LeanVerify
def rebalancr_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= rebalancr_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

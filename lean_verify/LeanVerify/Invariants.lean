import LeanVerify.Transitions
namespace LeanVerify
def accipiter_strike_engineSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= accipiter_strike_engineMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

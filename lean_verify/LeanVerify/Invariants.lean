import LeanVerify.Transitions
namespace LeanVerify
def supremSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= supremMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

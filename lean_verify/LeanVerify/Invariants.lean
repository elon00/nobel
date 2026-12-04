import LeanVerify.Transitions
namespace LeanVerify
def nobelSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= nobelMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

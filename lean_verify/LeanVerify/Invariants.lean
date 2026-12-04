import LeanVerify.Transitions
namespace LeanVerify
def curtainSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= curtainMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

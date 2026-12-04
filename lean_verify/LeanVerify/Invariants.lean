import LeanVerify.Transitions
namespace LeanVerify
def roadxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= roadxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

import LeanVerify.Transitions
namespace LeanVerify
def fringilla_finch_evaluatorSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= fringilla_finch_evaluatorMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

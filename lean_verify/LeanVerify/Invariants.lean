import LeanVerify.Transitions
namespace LeanVerify
def hydraSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hydraMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

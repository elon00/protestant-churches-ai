import LeanVerify.Transitions
namespace LeanVerify
def protestant_churches_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= protestant_churches_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

import LeanVerify.Transitions
namespace LeanVerify
def dimeSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= dimeMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

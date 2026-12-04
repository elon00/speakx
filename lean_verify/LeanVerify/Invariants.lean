import LeanVerify.Transitions
namespace LeanVerify
def speakxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= speakxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

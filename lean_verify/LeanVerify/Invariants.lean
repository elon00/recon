import LeanVerify.Transitions
namespace LeanVerify
def reconSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= reconMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

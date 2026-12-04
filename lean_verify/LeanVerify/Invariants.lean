import LeanVerify.Transitions
namespace LeanVerify
def mockxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= mockxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

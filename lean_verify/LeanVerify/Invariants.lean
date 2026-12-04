import LeanVerify.Transitions
namespace LeanVerify
def fhexSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= fhexMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

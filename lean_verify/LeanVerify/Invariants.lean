import LeanVerify.Transitions
namespace LeanVerify
def cloakxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= cloakxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

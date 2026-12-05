import LeanVerify.Transitions
namespace LeanVerify
def cloakx_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= cloakx_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

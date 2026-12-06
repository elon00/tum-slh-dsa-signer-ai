import LeanVerify.Transitions
namespace LeanVerify
def tum_slh_dsa_signer_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tum_slh_dsa_signer_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

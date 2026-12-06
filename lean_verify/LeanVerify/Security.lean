import LeanVerify.Invariants
namespace LeanVerify
theorem tum_slh_dsa_signer_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tum_slh_dsa_signer_aiMint st amt val = none := by
  simp [tum_slh_dsa_signer_aiMint, hLock]

theorem tum_slh_dsa_signer_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tum_slh_dsa_signer_aiUnitCostWei) : tum_slh_dsa_signer_aiMint st amt val = none := by
  unfold tum_slh_dsa_signer_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem tum_slh_dsa_signer_ai_zero_owner_rejected (st : ContractState) :
    tum_slh_dsa_signer_aiAcceptOwner st 0 = none := by
  simp [tum_slh_dsa_signer_aiAcceptOwner]
end LeanVerify

import LeanVerify.Correctness
namespace LeanVerify
def tum_slh_dsa_signer_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tum_slh_dsa_signer_aiMint tum_slh_dsa_signer_aiInit 2 (2 * tum_slh_dsa_signer_aiUnitCostWei)).isSome = true := by decide
example : tum_slh_dsa_signer_aiMint { tum_slh_dsa_signer_aiInit with locked := 2 } 1 tum_slh_dsa_signer_aiUnitCostWei = none := by decide
example : tum_slh_dsa_signer_aiAcceptOwner tum_slh_dsa_signer_aiInit 0 = none := by decide
end LeanVerify

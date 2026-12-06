-- Grounded in tum-slh-dsa-signer-ai (contracts/TUMSLHProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def tum_slh_dsa_signer_aiUnitCostWei : Nat := 100000
def tum_slh_dsa_signer_aiMaxCap : Nat := 10000
def tum_slh_dsa_signer_aiDecimals : Nat := 9
inductive TumSlhDsaSignerAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

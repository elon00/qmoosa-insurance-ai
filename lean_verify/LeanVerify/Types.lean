-- Grounded in qmoosa-insurance-ai (contracts/QmoosaUniversalInsuranceCore.sol, src/main.rs, src/qmoosa_global_actuary.py, tests/reality_check_harness.py)
namespace LeanVerify
def qmoosa_insurance_aiUnitCostWei : Nat := 100000
def qmoosa_insurance_aiMaxCap : Nat := 10000
def qmoosa_insurance_aiDecimals : Nat := 9
inductive QmoosaInsuranceAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

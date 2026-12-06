import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_insurance_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_insurance_aiMint qmoosa_insurance_aiInit 2 (2 * qmoosa_insurance_aiUnitCostWei)).isSome = true := by decide
example : qmoosa_insurance_aiMint { qmoosa_insurance_aiInit with locked := 2 } 1 qmoosa_insurance_aiUnitCostWei = none := by decide
example : qmoosa_insurance_aiAcceptOwner qmoosa_insurance_aiInit 0 = none := by decide
end LeanVerify

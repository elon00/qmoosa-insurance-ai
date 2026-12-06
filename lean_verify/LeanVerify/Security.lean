import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_insurance_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_insurance_aiMint st amt val = none := by
  simp [qmoosa_insurance_aiMint, hLock]

theorem qmoosa_insurance_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_insurance_aiUnitCostWei) : qmoosa_insurance_aiMint st amt val = none := by
  unfold qmoosa_insurance_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_insurance_ai_zero_owner_rejected (st : ContractState) :
    qmoosa_insurance_aiAcceptOwner st 0 = none := by
  simp [qmoosa_insurance_aiAcceptOwner]
end LeanVerify

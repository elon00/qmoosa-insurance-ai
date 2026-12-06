import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_insurance_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_insurance_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

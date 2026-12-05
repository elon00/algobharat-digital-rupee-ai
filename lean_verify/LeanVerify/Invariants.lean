import LeanVerify.Transitions
namespace LeanVerify
def algobharat_digital_rupee_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= algobharat_digital_rupee_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

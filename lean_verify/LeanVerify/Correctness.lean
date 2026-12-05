import LeanVerify.Security
namespace LeanVerify
theorem algobharat_digital_rupee_ai_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : algobharat_digital_rupee_aiMint st amt val = some st') :
    st'.totalSupply <= algobharat_digital_rupee_aiMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold algobharat_digital_rupee_aiMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem algobharat_digital_rupee_ai_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : algobharat_digital_rupee_aiMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold algobharat_digital_rupee_aiMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify

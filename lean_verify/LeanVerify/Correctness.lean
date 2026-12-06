import LeanVerify.Security
namespace LeanVerify
theorem fringilla_finch_evaluator_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : fringilla_finch_evaluatorMint st amt val = some st') :
    st'.totalSupply <= fringilla_finch_evaluatorMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold fringilla_finch_evaluatorMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem fringilla_finch_evaluator_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : fringilla_finch_evaluatorMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold fringilla_finch_evaluatorMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify

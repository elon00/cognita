import LeanVerify.Security
namespace LeanVerify
theorem cognita_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : cognitaMint st amt val = some st') :
    st'.totalSupply <= cognitaMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold cognitaMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem cognita_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : cognitaMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold cognitaMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify

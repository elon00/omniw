import LeanVerify.Security
namespace LeanVerify
theorem omniw_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : omniwMint st amt val = some st') :
    st'.totalSupply <= omniwMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold omniwMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem omniw_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : omniwMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold omniwMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify

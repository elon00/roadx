import LeanVerify.Security
namespace LeanVerify
theorem roadx_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : roadxMint st amt val = some st') :
    st'.totalSupply <= roadxMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold roadxMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem roadx_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : roadxMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold roadxMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify

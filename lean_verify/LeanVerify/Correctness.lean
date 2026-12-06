import LeanVerify.Security
namespace LeanVerify
theorem accipiter_strike_engine_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : accipiter_strike_engineMint st amt val = some st') :
    st'.totalSupply <= accipiter_strike_engineMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold accipiter_strike_engineMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem accipiter_strike_engine_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : accipiter_strike_engineMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold accipiter_strike_engineMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify

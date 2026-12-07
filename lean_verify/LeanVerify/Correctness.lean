import LeanVerify.Security
namespace LeanVerify
theorem larus_shoreline_gateway_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : larus_shoreline_gatewayMint st amt val = some st') :
    st'.totalSupply <= larus_shoreline_gatewayMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold larus_shoreline_gatewayMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem larus_shoreline_gateway_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : larus_shoreline_gatewayMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold larus_shoreline_gatewayMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify

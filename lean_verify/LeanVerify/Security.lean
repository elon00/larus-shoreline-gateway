import LeanVerify.Invariants
namespace LeanVerify
theorem larus_shoreline_gateway_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : larus_shoreline_gatewayMint st amt val = none := by
  simp [larus_shoreline_gatewayMint, hLock]

theorem larus_shoreline_gateway_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * larus_shoreline_gatewayUnitCostWei) : larus_shoreline_gatewayMint st amt val = none := by
  unfold larus_shoreline_gatewayMint
  simp [Nat.not_le_of_lt hUnder]

theorem larus_shoreline_gateway_zero_owner_rejected (st : ContractState) :
    larus_shoreline_gatewayAcceptOwner st 0 = none := by
  simp [larus_shoreline_gatewayAcceptOwner]
end LeanVerify

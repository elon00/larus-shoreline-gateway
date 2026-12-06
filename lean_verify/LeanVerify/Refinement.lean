import LeanVerify.Correctness
namespace LeanVerify
def larus_shoreline_gatewayInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (larus_shoreline_gatewayMint larus_shoreline_gatewayInit 2 (2 * larus_shoreline_gatewayUnitCostWei)).isSome = true := by decide
example : larus_shoreline_gatewayMint { larus_shoreline_gatewayInit with locked := 2 } 1 larus_shoreline_gatewayUnitCostWei = none := by decide
example : larus_shoreline_gatewayAcceptOwner larus_shoreline_gatewayInit 0 = none := by decide
end LeanVerify

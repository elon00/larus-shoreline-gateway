-- Grounded in larus-shoreline-gateway (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def larus_shoreline_gatewayUnitCostWei : Nat := 100000
def larus_shoreline_gatewayMaxCap : Nat := 10000
def larus_shoreline_gatewayDecimals : Nat := 18
inductive LarusShorelineGatewayErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

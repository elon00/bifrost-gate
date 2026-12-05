-- Grounded in bifrost-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def bifrost_gateUnitCostWei : Nat := 100000
def bifrost_gateMaxCap : Nat := 10000
def bifrost_gateDecimals : Nat := 18
inductive BifrostGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

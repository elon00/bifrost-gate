import LeanVerify.Correctness
namespace LeanVerify
def bifrost_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bifrost_gateMint bifrost_gateInit 2 (2 * bifrost_gateUnitCostWei)).isSome = true := by decide
example : bifrost_gateMint { bifrost_gateInit with locked := 2 } 1 bifrost_gateUnitCostWei = none := by decide
example : bifrost_gateAcceptOwner bifrost_gateInit 0 = none := by decide
end LeanVerify

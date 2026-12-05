import LeanVerify.Correctness
namespace LeanVerify
def optimus_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (optimus_gateMint optimus_gateInit 2 (2 * optimus_gateUnitCostWei)).isSome = true := by decide
example : optimus_gateMint { optimus_gateInit with locked := 2 } 1 optimus_gateUnitCostWei = none := by decide
example : optimus_gateAcceptOwner optimus_gateInit 0 = none := by decide
end LeanVerify

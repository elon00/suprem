import LeanVerify.Correctness
namespace LeanVerify
def supremInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (supremMint supremInit 2 (2 * supremUnitCostWei)).isSome = true := by decide
example : supremMint { supremInit with locked := 2 } 1 supremUnitCostWei = none := by decide
example : supremAcceptOwner supremInit 0 = none := by decide
end LeanVerify

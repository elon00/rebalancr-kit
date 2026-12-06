import LeanVerify.Correctness
namespace LeanVerify
def rebalancr_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (rebalancr_kitMint rebalancr_kitInit 2 (2 * rebalancr_kitUnitCostWei)).isSome = true := by decide
example : rebalancr_kitMint { rebalancr_kitInit with locked := 2 } 1 rebalancr_kitUnitCostWei = none := by decide
example : rebalancr_kitAcceptOwner rebalancr_kitInit 0 = none := by decide
end LeanVerify

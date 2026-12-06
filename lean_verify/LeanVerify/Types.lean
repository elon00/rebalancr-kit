-- Grounded in rebalancr-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def rebalancr_kitUnitCostWei : Nat := 100000
def rebalancr_kitMaxCap : Nat := 10000
def rebalancr_kitDecimals : Nat := 18
inductive RebalancrKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

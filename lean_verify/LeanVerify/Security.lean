import LeanVerify.Invariants
namespace LeanVerify
theorem rebalancr_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : rebalancr_kitMint st amt val = none := by
  simp [rebalancr_kitMint, hLock]

theorem rebalancr_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * rebalancr_kitUnitCostWei) : rebalancr_kitMint st amt val = none := by
  unfold rebalancr_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem rebalancr_kit_zero_owner_rejected (st : ContractState) :
    rebalancr_kitAcceptOwner st 0 = none := by
  simp [rebalancr_kitAcceptOwner]
end LeanVerify

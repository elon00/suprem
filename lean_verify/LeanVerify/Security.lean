import LeanVerify.Invariants
namespace LeanVerify
theorem suprem_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : supremMint st amt val = none := by
  simp [supremMint, hLock]

theorem suprem_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * supremUnitCostWei) : supremMint st amt val = none := by
  unfold supremMint
  simp [Nat.not_le_of_lt hUnder]

theorem suprem_zero_owner_rejected (st : ContractState) :
    supremAcceptOwner st 0 = none := by
  simp [supremAcceptOwner]
end LeanVerify

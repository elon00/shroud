import LeanVerify.Invariants
namespace LeanVerify
theorem shroud_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : shroudMint st amt val = none := by
  simp [shroudMint, hLock]

theorem shroud_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * shroudUnitCostWei) : shroudMint st amt val = none := by
  unfold shroudMint
  simp [Nat.not_le_of_lt hUnder]

theorem shroud_zero_owner_rejected (st : ContractState) :
    shroudAcceptOwner st 0 = none := by
  simp [shroudAcceptOwner]
end LeanVerify

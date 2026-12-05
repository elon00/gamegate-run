import LeanVerify.Invariants
namespace LeanVerify
theorem gamegate_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : gamegate_runMint st amt val = none := by
  simp [gamegate_runMint, hLock]

theorem gamegate_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * gamegate_runUnitCostWei) : gamegate_runMint st amt val = none := by
  unfold gamegate_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem gamegate_run_zero_owner_rejected (st : ContractState) :
    gamegate_runAcceptOwner st 0 = none := by
  simp [gamegate_runAcceptOwner]
end LeanVerify

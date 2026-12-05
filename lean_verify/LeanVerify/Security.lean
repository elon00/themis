import LeanVerify.Invariants
namespace LeanVerify
theorem themis_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : themisMint st amt val = none := by
  simp [themisMint, hLock]

theorem themis_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * themisUnitCostWei) : themisMint st amt val = none := by
  unfold themisMint
  simp [Nat.not_le_of_lt hUnder]

theorem themis_zero_owner_rejected (st : ContractState) :
    themisAcceptOwner st 0 = none := by
  simp [themisAcceptOwner]
end LeanVerify

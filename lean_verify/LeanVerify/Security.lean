import LeanVerify.Invariants
namespace LeanVerify
theorem paypos_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : paypos_lensMint st amt val = none := by
  simp [paypos_lensMint, hLock]

theorem paypos_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * paypos_lensUnitCostWei) : paypos_lensMint st amt val = none := by
  unfold paypos_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem paypos_lens_zero_owner_rejected (st : ContractState) :
    paypos_lensAcceptOwner st 0 = none := by
  simp [paypos_lensAcceptOwner]
end LeanVerify

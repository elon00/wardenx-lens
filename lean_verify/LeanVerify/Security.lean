import LeanVerify.Invariants
namespace LeanVerify
theorem wardenx_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : wardenx_lensMint st amt val = none := by
  simp [wardenx_lensMint, hLock]

theorem wardenx_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * wardenx_lensUnitCostWei) : wardenx_lensMint st amt val = none := by
  unfold wardenx_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem wardenx_lens_zero_owner_rejected (st : ContractState) :
    wardenx_lensAcceptOwner st 0 = none := by
  simp [wardenx_lensAcceptOwner]
end LeanVerify

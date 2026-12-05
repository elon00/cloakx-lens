import LeanVerify.Invariants
namespace LeanVerify
theorem cloakx_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : cloakx_lensMint st amt val = none := by
  simp [cloakx_lensMint, hLock]

theorem cloakx_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * cloakx_lensUnitCostWei) : cloakx_lensMint st amt val = none := by
  unfold cloakx_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem cloakx_lens_zero_owner_rejected (st : ContractState) :
    cloakx_lensAcceptOwner st 0 = none := by
  simp [cloakx_lensAcceptOwner]
end LeanVerify

import LeanVerify.Invariants
namespace LeanVerify
theorem cloakx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : cloakxMint st amt val = none := by
  simp [cloakxMint, hLock]

theorem cloakx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * cloakxUnitCostWei) : cloakxMint st amt val = none := by
  unfold cloakxMint
  simp [Nat.not_le_of_lt hUnder]

theorem cloakx_zero_owner_rejected (st : ContractState) :
    cloakxAcceptOwner st 0 = none := by
  simp [cloakxAcceptOwner]
end LeanVerify

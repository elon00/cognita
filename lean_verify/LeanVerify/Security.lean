import LeanVerify.Invariants
namespace LeanVerify
theorem cognita_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : cognitaMint st amt val = none := by
  simp [cognitaMint, hLock]

theorem cognita_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * cognitaUnitCostWei) : cognitaMint st amt val = none := by
  unfold cognitaMint
  simp [Nat.not_le_of_lt hUnder]

theorem cognita_zero_owner_rejected (st : ContractState) :
    cognitaAcceptOwner st 0 = none := by
  simp [cognitaAcceptOwner]
end LeanVerify

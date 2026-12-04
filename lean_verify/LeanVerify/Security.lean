import LeanVerify.Invariants
namespace LeanVerify
theorem dime_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : dimeMint st amt val = none := by
  simp [dimeMint, hLock]

theorem dime_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * dimeUnitCostWei) : dimeMint st amt val = none := by
  unfold dimeMint
  simp [Nat.not_le_of_lt hUnder]

theorem dime_zero_owner_rejected (st : ContractState) :
    dimeAcceptOwner st 0 = none := by
  simp [dimeAcceptOwner]
end LeanVerify

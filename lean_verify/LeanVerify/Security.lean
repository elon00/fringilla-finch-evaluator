import LeanVerify.Invariants
namespace LeanVerify
theorem fringilla_finch_evaluator_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : fringilla_finch_evaluatorMint st amt val = none := by
  simp [fringilla_finch_evaluatorMint, hLock]

theorem fringilla_finch_evaluator_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * fringilla_finch_evaluatorUnitCostWei) : fringilla_finch_evaluatorMint st amt val = none := by
  unfold fringilla_finch_evaluatorMint
  simp [Nat.not_le_of_lt hUnder]

theorem fringilla_finch_evaluator_zero_owner_rejected (st : ContractState) :
    fringilla_finch_evaluatorAcceptOwner st 0 = none := by
  simp [fringilla_finch_evaluatorAcceptOwner]
end LeanVerify

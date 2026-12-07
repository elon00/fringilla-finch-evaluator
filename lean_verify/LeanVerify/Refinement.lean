import LeanVerify.Correctness
namespace LeanVerify
def fringilla_finch_evaluatorInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (fringilla_finch_evaluatorMint fringilla_finch_evaluatorInit 2 (2 * fringilla_finch_evaluatorUnitCostWei)).isSome = true := by decide
example : fringilla_finch_evaluatorMint { fringilla_finch_evaluatorInit with locked := 2 } 1 fringilla_finch_evaluatorUnitCostWei = none := by decide
example : fringilla_finch_evaluatorAcceptOwner fringilla_finch_evaluatorInit 0 = none := by decide
end LeanVerify

-- Grounded in fringilla-finch-evaluator (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def fringilla_finch_evaluatorUnitCostWei : Nat := 100000
def fringilla_finch_evaluatorMaxCap : Nat := 10000
def fringilla_finch_evaluatorDecimals : Nat := 18
inductive FringillaFinchEvaluatorErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

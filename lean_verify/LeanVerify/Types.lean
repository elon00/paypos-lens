-- Grounded in paypos-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def paypos_lensUnitCostWei : Nat := 100000
def paypos_lensMaxCap : Nat := 10000
def paypos_lensDecimals : Nat := 18
inductive PayposLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

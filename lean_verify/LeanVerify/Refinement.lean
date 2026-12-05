import LeanVerify.Correctness
namespace LeanVerify
def paypos_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (paypos_lensMint paypos_lensInit 2 (2 * paypos_lensUnitCostWei)).isSome = true := by decide
example : paypos_lensMint { paypos_lensInit with locked := 2 } 1 paypos_lensUnitCostWei = none := by decide
example : paypos_lensAcceptOwner paypos_lensInit 0 = none := by decide
end LeanVerify

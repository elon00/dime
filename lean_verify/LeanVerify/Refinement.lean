import LeanVerify.Correctness
namespace LeanVerify
def dimeInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (dimeMint dimeInit 2 (2 * dimeUnitCostWei)).isSome = true := by decide
example : dimeMint { dimeInit with locked := 2 } 1 dimeUnitCostWei = none := by decide
example : dimeAcceptOwner dimeInit 0 = none := by decide
end LeanVerify

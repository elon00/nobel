import LeanVerify.Correctness
namespace LeanVerify
def nobelInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (nobelMint nobelInit 2 (2 * nobelUnitCostWei)).isSome = true := by decide
example : nobelMint { nobelInit with locked := 2 } 1 nobelUnitCostWei = none := by decide
example : nobelAcceptOwner nobelInit 0 = none := by decide
end LeanVerify

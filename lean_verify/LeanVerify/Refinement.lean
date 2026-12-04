import LeanVerify.Correctness
namespace LeanVerify
def roadxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (roadxMint roadxInit 2 (2 * roadxUnitCostWei)).isSome = true := by decide
example : roadxMint { roadxInit with locked := 2 } 1 roadxUnitCostWei = none := by decide
example : roadxAcceptOwner roadxInit 0 = none := by decide
end LeanVerify

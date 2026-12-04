import LeanVerify.Correctness
namespace LeanVerify
def risexInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (risexMint risexInit 2 (2 * risexUnitCostWei)).isSome = true := by decide
example : risexMint { risexInit with locked := 2 } 1 risexUnitCostWei = none := by decide
example : risexAcceptOwner risexInit 0 = none := by decide
end LeanVerify

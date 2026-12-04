import LeanVerify.Correctness
namespace LeanVerify
def liquidInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (liquidMint liquidInit 2 (2 * liquidUnitCostWei)).isSome = true := by decide
example : liquidMint { liquidInit with locked := 2 } 1 liquidUnitCostWei = none := by decide
example : liquidAcceptOwner liquidInit 0 = none := by decide
end LeanVerify

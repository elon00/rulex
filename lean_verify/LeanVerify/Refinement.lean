import LeanVerify.Correctness
namespace LeanVerify
def rulexInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (rulexMint rulexInit 2 (2 * rulexUnitCostWei)).isSome = true := by decide
example : rulexMint { rulexInit with locked := 2 } 1 rulexUnitCostWei = none := by decide
example : rulexAcceptOwner rulexInit 0 = none := by decide
end LeanVerify

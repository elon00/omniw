import LeanVerify.Correctness
namespace LeanVerify
def omniwInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (omniwMint omniwInit 2 (2 * omniwUnitCostWei)).isSome = true := by decide
example : omniwMint { omniwInit with locked := 2 } 1 omniwUnitCostWei = none := by decide
example : omniwAcceptOwner omniwInit 0 = none := by decide
end LeanVerify

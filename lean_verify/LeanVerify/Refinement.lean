import LeanVerify.Correctness
namespace LeanVerify
def curtainInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (curtainMint curtainInit 2 (2 * curtainUnitCostWei)).isSome = true := by decide
example : curtainMint { curtainInit with locked := 2 } 1 curtainUnitCostWei = none := by decide
example : curtainAcceptOwner curtainInit 0 = none := by decide
end LeanVerify

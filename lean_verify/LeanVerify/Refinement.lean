import LeanVerify.Correctness
namespace LeanVerify
def protestant_churches_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (protestant_churches_aiMint protestant_churches_aiInit 2 (2 * protestant_churches_aiUnitCostWei)).isSome = true := by decide
example : protestant_churches_aiMint { protestant_churches_aiInit with locked := 2 } 1 protestant_churches_aiUnitCostWei = none := by decide
example : protestant_churches_aiAcceptOwner protestant_churches_aiInit 0 = none := by decide
end LeanVerify

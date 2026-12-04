import LeanVerify.Correctness
namespace LeanVerify
def mockxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (mockxMint mockxInit 2 (2 * mockxUnitCostWei)).isSome = true := by decide
example : mockxMint { mockxInit with locked := 2 } 1 mockxUnitCostWei = none := by decide
example : mockxAcceptOwner mockxInit 0 = none := by decide
end LeanVerify

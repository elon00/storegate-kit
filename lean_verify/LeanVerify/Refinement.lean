import LeanVerify.Correctness
namespace LeanVerify
def storegate_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (storegate_kitMint storegate_kitInit 2 (2 * storegate_kitUnitCostWei)).isSome = true := by decide
example : storegate_kitMint { storegate_kitInit with locked := 2 } 1 storegate_kitUnitCostWei = none := by decide
example : storegate_kitAcceptOwner storegate_kitInit 0 = none := by decide
end LeanVerify

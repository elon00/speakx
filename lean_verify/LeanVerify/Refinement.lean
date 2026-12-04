import LeanVerify.Correctness
namespace LeanVerify
def speakxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (speakxMint speakxInit 2 (2 * speakxUnitCostWei)).isSome = true := by decide
example : speakxMint { speakxInit with locked := 2 } 1 speakxUnitCostWei = none := by decide
example : speakxAcceptOwner speakxInit 0 = none := by decide
end LeanVerify

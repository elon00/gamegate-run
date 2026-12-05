import LeanVerify.Correctness
namespace LeanVerify
def gamegate_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (gamegate_runMint gamegate_runInit 2 (2 * gamegate_runUnitCostWei)).isSome = true := by decide
example : gamegate_runMint { gamegate_runInit with locked := 2 } 1 gamegate_runUnitCostWei = none := by decide
example : gamegate_runAcceptOwner gamegate_runInit 0 = none := by decide
end LeanVerify

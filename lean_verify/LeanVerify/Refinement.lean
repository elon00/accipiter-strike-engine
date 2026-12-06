import LeanVerify.Correctness
namespace LeanVerify
def accipiter_strike_engineInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (accipiter_strike_engineMint accipiter_strike_engineInit 2 (2 * accipiter_strike_engineUnitCostWei)).isSome = true := by decide
example : accipiter_strike_engineMint { accipiter_strike_engineInit with locked := 2 } 1 accipiter_strike_engineUnitCostWei = none := by decide
example : accipiter_strike_engineAcceptOwner accipiter_strike_engineInit 0 = none := by decide
end LeanVerify

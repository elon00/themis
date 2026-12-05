import LeanVerify.Correctness
namespace LeanVerify
def themisInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (themisMint themisInit 2 (2 * themisUnitCostWei)).isSome = true := by decide
example : themisMint { themisInit with locked := 2 } 1 themisUnitCostWei = none := by decide
example : themisAcceptOwner themisInit 0 = none := by decide
end LeanVerify

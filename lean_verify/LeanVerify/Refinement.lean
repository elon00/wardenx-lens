import LeanVerify.Correctness
namespace LeanVerify
def wardenx_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (wardenx_lensMint wardenx_lensInit 2 (2 * wardenx_lensUnitCostWei)).isSome = true := by decide
example : wardenx_lensMint { wardenx_lensInit with locked := 2 } 1 wardenx_lensUnitCostWei = none := by decide
example : wardenx_lensAcceptOwner wardenx_lensInit 0 = none := by decide
end LeanVerify

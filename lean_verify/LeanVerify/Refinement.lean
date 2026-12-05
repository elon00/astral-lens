import LeanVerify.Correctness
namespace LeanVerify
def astral_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (astral_lensMint astral_lensInit 2 (2 * astral_lensUnitCostWei)).isSome = true := by decide
example : astral_lensMint { astral_lensInit with locked := 2 } 1 astral_lensUnitCostWei = none := by decide
example : astral_lensAcceptOwner astral_lensInit 0 = none := by decide
end LeanVerify

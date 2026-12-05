-- Grounded in astral-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def astral_lensUnitCostWei : Nat := 100000
def astral_lensMaxCap : Nat := 10000
def astral_lensDecimals : Nat := 18
inductive AstralLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

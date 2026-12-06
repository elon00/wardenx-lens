-- Grounded in wardenx-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def wardenx_lensUnitCostWei : Nat := 100000
def wardenx_lensMaxCap : Nat := 10000
def wardenx_lensDecimals : Nat := 18
inductive WardenxLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

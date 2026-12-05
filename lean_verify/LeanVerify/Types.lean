-- Grounded in themis (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def themisUnitCostWei : Nat := 100000
def themisMaxCap : Nat := 10000
def themisDecimals : Nat := 18
inductive ThemisErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

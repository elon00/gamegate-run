-- Grounded in gamegate-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def gamegate_runUnitCostWei : Nat := 100000
def gamegate_runMaxCap : Nat := 10000
def gamegate_runDecimals : Nat := 18
inductive GamegateRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

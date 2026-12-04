-- Grounded in nobel (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def nobelUnitCostWei : Nat := 1
def nobelMaxCap : Nat := 10000
def nobelDecimals : Nat := 9
inductive NobelErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

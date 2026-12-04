-- Grounded in dime (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def dimeUnitCostWei : Nat := 1
def dimeMaxCap : Nat := 10000
def dimeDecimals : Nat := 9
inductive DimeErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

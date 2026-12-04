-- Grounded in omniw (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def omniwUnitCostWei : Nat := 1
def omniwMaxCap : Nat := 10000
def omniwDecimals : Nat := 9
inductive OmniwErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

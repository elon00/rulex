-- Grounded in rulex (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def rulexUnitCostWei : Nat := 1
def rulexMaxCap : Nat := 10000
def rulexDecimals : Nat := 9
inductive RulexErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

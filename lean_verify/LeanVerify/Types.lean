-- Grounded in cognita (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def cognitaUnitCostWei : Nat := 1
def cognitaMaxCap : Nat := 10000
def cognitaDecimals : Nat := 9
inductive CognitaErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

-- Grounded in liquid (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def liquidUnitCostWei : Nat := 1
def liquidMaxCap : Nat := 10000
def liquidDecimals : Nat := 9
inductive LiquidErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

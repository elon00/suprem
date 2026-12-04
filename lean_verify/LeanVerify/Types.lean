-- Grounded in suprem (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def supremUnitCostWei : Nat := 1
def supremMaxCap : Nat := 10000
def supremDecimals : Nat := 9
inductive SupremErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

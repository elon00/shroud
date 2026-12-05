-- Grounded in shroud (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def shroudUnitCostWei : Nat := 1
def shroudMaxCap : Nat := 10000
def shroudDecimals : Nat := 9
inductive ShroudErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

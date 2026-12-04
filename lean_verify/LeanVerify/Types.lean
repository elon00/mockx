-- Grounded in mockx (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def mockxUnitCostWei : Nat := 100000
def mockxMaxCap : Nat := 10000
def mockxDecimals : Nat := 18
inductive MockxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

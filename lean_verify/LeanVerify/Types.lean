-- Grounded in roadx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def roadxUnitCostWei : Nat := 1
def roadxMaxCap : Nat := 10000
def roadxDecimals : Nat := 9
inductive RoadxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

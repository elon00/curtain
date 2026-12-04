-- Grounded in curtain (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def curtainUnitCostWei : Nat := 1
def curtainMaxCap : Nat := 10000
def curtainDecimals : Nat := 9
inductive CurtainErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

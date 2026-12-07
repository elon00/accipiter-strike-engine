-- Grounded in accipiter-strike-engine (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def accipiter_strike_engineUnitCostWei : Nat := 100000
def accipiter_strike_engineMaxCap : Nat := 10000
def accipiter_strike_engineDecimals : Nat := 18
inductive AccipiterStrikeEngineErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

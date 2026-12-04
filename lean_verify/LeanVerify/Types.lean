-- Grounded in recon (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def reconUnitCostWei : Nat := 1
def reconMaxCap : Nat := 10000
def reconDecimals : Nat := 9
inductive ReconErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

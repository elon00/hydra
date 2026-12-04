-- Grounded in hydra (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hydraUnitCostWei : Nat := 100000
def hydraMaxCap : Nat := 10000
def hydraDecimals : Nat := 18
inductive HydraErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

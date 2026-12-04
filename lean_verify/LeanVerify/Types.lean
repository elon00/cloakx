-- Grounded in cloakx (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def cloakxUnitCostWei : Nat := 100000
def cloakxMaxCap : Nat := 10000
def cloakxDecimals : Nat := 18
inductive CloakxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

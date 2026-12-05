-- Grounded in cloakx-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def cloakx_lensUnitCostWei : Nat := 100000
def cloakx_lensMaxCap : Nat := 10000
def cloakx_lensDecimals : Nat := 18
inductive CloakxLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

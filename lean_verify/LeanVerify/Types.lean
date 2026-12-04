-- Grounded in fhex (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def fhexUnitCostWei : Nat := 100000
def fhexMaxCap : Nat := 10000
def fhexDecimals : Nat := 18
inductive FhexErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

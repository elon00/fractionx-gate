-- Grounded in fractionx-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def fractionx_gateUnitCostWei : Nat := 100000
def fractionx_gateMaxCap : Nat := 10000
def fractionx_gateDecimals : Nat := 18
inductive FractionxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

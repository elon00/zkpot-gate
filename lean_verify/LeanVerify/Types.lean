-- Grounded in zkpot-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def zkpot_gateUnitCostWei : Nat := 100000
def zkpot_gateMaxCap : Nat := 10000
def zkpot_gateDecimals : Nat := 18
inductive ZkpotGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

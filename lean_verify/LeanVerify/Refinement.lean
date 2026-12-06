import LeanVerify.Correctness
namespace LeanVerify
def zkpot_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (zkpot_gateMint zkpot_gateInit 2 (2 * zkpot_gateUnitCostWei)).isSome = true := by decide
example : zkpot_gateMint { zkpot_gateInit with locked := 2 } 1 zkpot_gateUnitCostWei = none := by decide
example : zkpot_gateAcceptOwner zkpot_gateInit 0 = none := by decide
end LeanVerify

import LeanVerify.Invariants
namespace LeanVerify
theorem zkpot_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : zkpot_gateMint st amt val = none := by
  simp [zkpot_gateMint, hLock]

theorem zkpot_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * zkpot_gateUnitCostWei) : zkpot_gateMint st amt val = none := by
  unfold zkpot_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem zkpot_gate_zero_owner_rejected (st : ContractState) :
    zkpot_gateAcceptOwner st 0 = none := by
  simp [zkpot_gateAcceptOwner]
end LeanVerify

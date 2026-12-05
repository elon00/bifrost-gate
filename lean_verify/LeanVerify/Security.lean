import LeanVerify.Invariants
namespace LeanVerify
theorem bifrost_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bifrost_gateMint st amt val = none := by
  simp [bifrost_gateMint, hLock]

theorem bifrost_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bifrost_gateUnitCostWei) : bifrost_gateMint st amt val = none := by
  unfold bifrost_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem bifrost_gate_zero_owner_rejected (st : ContractState) :
    bifrost_gateAcceptOwner st 0 = none := by
  simp [bifrost_gateAcceptOwner]
end LeanVerify

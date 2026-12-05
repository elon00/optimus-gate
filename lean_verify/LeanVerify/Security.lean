import LeanVerify.Invariants
namespace LeanVerify
theorem optimus_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : optimus_gateMint st amt val = none := by
  simp [optimus_gateMint, hLock]

theorem optimus_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * optimus_gateUnitCostWei) : optimus_gateMint st amt val = none := by
  unfold optimus_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem optimus_gate_zero_owner_rejected (st : ContractState) :
    optimus_gateAcceptOwner st 0 = none := by
  simp [optimus_gateAcceptOwner]
end LeanVerify

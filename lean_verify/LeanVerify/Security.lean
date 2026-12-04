import LeanVerify.Invariants
namespace LeanVerify
theorem hydra_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hydraMint st amt val = none := by
  simp [hydraMint, hLock]

theorem hydra_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hydraUnitCostWei) : hydraMint st amt val = none := by
  unfold hydraMint
  simp [Nat.not_le_of_lt hUnder]

theorem hydra_zero_owner_rejected (st : ContractState) :
    hydraAcceptOwner st 0 = none := by
  simp [hydraAcceptOwner]
end LeanVerify

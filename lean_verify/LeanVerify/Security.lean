import LeanVerify.Invariants
namespace LeanVerify
theorem rulex_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : rulexMint st amt val = none := by
  simp [rulexMint, hLock]

theorem rulex_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * rulexUnitCostWei) : rulexMint st amt val = none := by
  unfold rulexMint
  simp [Nat.not_le_of_lt hUnder]

theorem rulex_zero_owner_rejected (st : ContractState) :
    rulexAcceptOwner st 0 = none := by
  simp [rulexAcceptOwner]
end LeanVerify

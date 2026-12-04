import LeanVerify.Invariants
namespace LeanVerify
theorem nobel_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : nobelMint st amt val = none := by
  simp [nobelMint, hLock]

theorem nobel_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * nobelUnitCostWei) : nobelMint st amt val = none := by
  unfold nobelMint
  simp [Nat.not_le_of_lt hUnder]

theorem nobel_zero_owner_rejected (st : ContractState) :
    nobelAcceptOwner st 0 = none := by
  simp [nobelAcceptOwner]
end LeanVerify

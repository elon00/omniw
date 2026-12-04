import LeanVerify.Invariants
namespace LeanVerify
theorem omniw_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : omniwMint st amt val = none := by
  simp [omniwMint, hLock]

theorem omniw_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * omniwUnitCostWei) : omniwMint st amt val = none := by
  unfold omniwMint
  simp [Nat.not_le_of_lt hUnder]

theorem omniw_zero_owner_rejected (st : ContractState) :
    omniwAcceptOwner st 0 = none := by
  simp [omniwAcceptOwner]
end LeanVerify

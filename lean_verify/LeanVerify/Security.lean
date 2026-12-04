import LeanVerify.Invariants
namespace LeanVerify
theorem liquid_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : liquidMint st amt val = none := by
  simp [liquidMint, hLock]

theorem liquid_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * liquidUnitCostWei) : liquidMint st amt val = none := by
  unfold liquidMint
  simp [Nat.not_le_of_lt hUnder]

theorem liquid_zero_owner_rejected (st : ContractState) :
    liquidAcceptOwner st 0 = none := by
  simp [liquidAcceptOwner]
end LeanVerify

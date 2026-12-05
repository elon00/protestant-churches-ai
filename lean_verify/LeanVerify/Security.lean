import LeanVerify.Invariants
namespace LeanVerify
theorem protestant_churches_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : protestant_churches_aiMint st amt val = none := by
  simp [protestant_churches_aiMint, hLock]

theorem protestant_churches_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * protestant_churches_aiUnitCostWei) : protestant_churches_aiMint st amt val = none := by
  unfold protestant_churches_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem protestant_churches_ai_zero_owner_rejected (st : ContractState) :
    protestant_churches_aiAcceptOwner st 0 = none := by
  simp [protestant_churches_aiAcceptOwner]
end LeanVerify

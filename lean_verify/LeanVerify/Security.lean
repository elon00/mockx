import LeanVerify.Invariants
namespace LeanVerify
theorem mockx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : mockxMint st amt val = none := by
  simp [mockxMint, hLock]

theorem mockx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * mockxUnitCostWei) : mockxMint st amt val = none := by
  unfold mockxMint
  simp [Nat.not_le_of_lt hUnder]

theorem mockx_zero_owner_rejected (st : ContractState) :
    mockxAcceptOwner st 0 = none := by
  simp [mockxAcceptOwner]
end LeanVerify

import LeanVerify.Invariants
namespace LeanVerify
theorem roadx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : roadxMint st amt val = none := by
  simp [roadxMint, hLock]

theorem roadx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * roadxUnitCostWei) : roadxMint st amt val = none := by
  unfold roadxMint
  simp [Nat.not_le_of_lt hUnder]

theorem roadx_zero_owner_rejected (st : ContractState) :
    roadxAcceptOwner st 0 = none := by
  simp [roadxAcceptOwner]
end LeanVerify

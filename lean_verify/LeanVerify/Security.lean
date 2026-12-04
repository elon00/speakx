import LeanVerify.Invariants
namespace LeanVerify
theorem speakx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : speakxMint st amt val = none := by
  simp [speakxMint, hLock]

theorem speakx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * speakxUnitCostWei) : speakxMint st amt val = none := by
  unfold speakxMint
  simp [Nat.not_le_of_lt hUnder]

theorem speakx_zero_owner_rejected (st : ContractState) :
    speakxAcceptOwner st 0 = none := by
  simp [speakxAcceptOwner]
end LeanVerify

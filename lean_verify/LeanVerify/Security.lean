import LeanVerify.Invariants
namespace LeanVerify
theorem curtain_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : curtainMint st amt val = none := by
  simp [curtainMint, hLock]

theorem curtain_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * curtainUnitCostWei) : curtainMint st amt val = none := by
  unfold curtainMint
  simp [Nat.not_le_of_lt hUnder]

theorem curtain_zero_owner_rejected (st : ContractState) :
    curtainAcceptOwner st 0 = none := by
  simp [curtainAcceptOwner]
end LeanVerify

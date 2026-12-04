import LeanVerify.Invariants
namespace LeanVerify
theorem fhex_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : fhexMint st amt val = none := by
  simp [fhexMint, hLock]

theorem fhex_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * fhexUnitCostWei) : fhexMint st amt val = none := by
  unfold fhexMint
  simp [Nat.not_le_of_lt hUnder]

theorem fhex_zero_owner_rejected (st : ContractState) :
    fhexAcceptOwner st 0 = none := by
  simp [fhexAcceptOwner]
end LeanVerify

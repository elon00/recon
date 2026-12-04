import LeanVerify.Invariants
namespace LeanVerify
theorem recon_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : reconMint st amt val = none := by
  simp [reconMint, hLock]

theorem recon_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * reconUnitCostWei) : reconMint st amt val = none := by
  unfold reconMint
  simp [Nat.not_le_of_lt hUnder]

theorem recon_zero_owner_rejected (st : ContractState) :
    reconAcceptOwner st 0 = none := by
  simp [reconAcceptOwner]
end LeanVerify

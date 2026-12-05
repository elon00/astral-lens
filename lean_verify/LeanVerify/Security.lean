import LeanVerify.Invariants
namespace LeanVerify
theorem astral_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : astral_lensMint st amt val = none := by
  simp [astral_lensMint, hLock]

theorem astral_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * astral_lensUnitCostWei) : astral_lensMint st amt val = none := by
  unfold astral_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem astral_lens_zero_owner_rejected (st : ContractState) :
    astral_lensAcceptOwner st 0 = none := by
  simp [astral_lensAcceptOwner]
end LeanVerify

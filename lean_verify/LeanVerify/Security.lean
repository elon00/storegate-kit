import LeanVerify.Invariants
namespace LeanVerify
theorem storegate_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : storegate_kitMint st amt val = none := by
  simp [storegate_kitMint, hLock]

theorem storegate_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * storegate_kitUnitCostWei) : storegate_kitMint st amt val = none := by
  unfold storegate_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem storegate_kit_zero_owner_rejected (st : ContractState) :
    storegate_kitAcceptOwner st 0 = none := by
  simp [storegate_kitAcceptOwner]
end LeanVerify

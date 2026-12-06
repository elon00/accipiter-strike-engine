import LeanVerify.Invariants
namespace LeanVerify
theorem accipiter_strike_engine_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : accipiter_strike_engineMint st amt val = none := by
  simp [accipiter_strike_engineMint, hLock]

theorem accipiter_strike_engine_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * accipiter_strike_engineUnitCostWei) : accipiter_strike_engineMint st amt val = none := by
  unfold accipiter_strike_engineMint
  simp [Nat.not_le_of_lt hUnder]

theorem accipiter_strike_engine_zero_owner_rejected (st : ContractState) :
    accipiter_strike_engineAcceptOwner st 0 = none := by
  simp [accipiter_strike_engineAcceptOwner]
end LeanVerify

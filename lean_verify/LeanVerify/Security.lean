import LeanVerify.Invariants
namespace LeanVerify
theorem tetra_neon_telemetry_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tetra_neon_telemetryMint st amt val = none := by
  simp [tetra_neon_telemetryMint, hLock]

theorem tetra_neon_telemetry_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tetra_neon_telemetryUnitCostWei) : tetra_neon_telemetryMint st amt val = none := by
  unfold tetra_neon_telemetryMint
  simp [Nat.not_le_of_lt hUnder]

theorem tetra_neon_telemetry_zero_owner_rejected (st : ContractState) :
    tetra_neon_telemetryAcceptOwner st 0 = none := by
  simp [tetra_neon_telemetryAcceptOwner]
end LeanVerify

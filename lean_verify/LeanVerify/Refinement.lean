import LeanVerify.Correctness
namespace LeanVerify
def tetra_neon_telemetryInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tetra_neon_telemetryMint tetra_neon_telemetryInit 2 (2 * tetra_neon_telemetryUnitCostWei)).isSome = true := by decide
example : tetra_neon_telemetryMint { tetra_neon_telemetryInit with locked := 2 } 1 tetra_neon_telemetryUnitCostWei = none := by decide
example : tetra_neon_telemetryAcceptOwner tetra_neon_telemetryInit 0 = none := by decide
end LeanVerify

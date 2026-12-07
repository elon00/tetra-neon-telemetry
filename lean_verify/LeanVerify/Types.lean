-- Grounded in tetra-neon-telemetry (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def tetra_neon_telemetryUnitCostWei : Nat := 100000
def tetra_neon_telemetryMaxCap : Nat := 10000
def tetra_neon_telemetryDecimals : Nat := 18
inductive TetraNeonTelemetryErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

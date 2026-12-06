import LeanVerify.Security
namespace LeanVerify
theorem tetra_neon_telemetry_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : tetra_neon_telemetryMint st amt val = some st') :
    st'.totalSupply <= tetra_neon_telemetryMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold tetra_neon_telemetryMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem tetra_neon_telemetry_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : tetra_neon_telemetryMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold tetra_neon_telemetryMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify

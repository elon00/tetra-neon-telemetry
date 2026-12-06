import LeanVerify.Transitions
namespace LeanVerify
def tetra_neon_telemetrySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tetra_neon_telemetryMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

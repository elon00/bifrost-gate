import LeanVerify.Transitions
namespace LeanVerify
def bifrost_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bifrost_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

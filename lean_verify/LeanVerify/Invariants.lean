import LeanVerify.Transitions
namespace LeanVerify
def larus_shoreline_gatewaySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= larus_shoreline_gatewayMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

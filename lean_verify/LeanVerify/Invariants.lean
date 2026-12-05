import LeanVerify.Transitions
namespace LeanVerify
def fractionx_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= fractionx_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

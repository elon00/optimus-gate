import LeanVerify.Transitions
namespace LeanVerify
def optimus_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= optimus_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

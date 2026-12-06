import LeanVerify.Transitions
namespace LeanVerify
def zkpot_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= zkpot_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

import LeanVerify.Transitions
namespace LeanVerify
def themisSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= themisMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

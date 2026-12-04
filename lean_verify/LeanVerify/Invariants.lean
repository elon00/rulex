import LeanVerify.Transitions
namespace LeanVerify
def rulexSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= rulexMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

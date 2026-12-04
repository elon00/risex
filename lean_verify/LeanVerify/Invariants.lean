import LeanVerify.Transitions
namespace LeanVerify
def risexSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= risexMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

import LeanVerify.Transitions
namespace LeanVerify
def wardenx_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= wardenx_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

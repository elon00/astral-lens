import LeanVerify.Transitions
namespace LeanVerify
def astral_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= astral_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

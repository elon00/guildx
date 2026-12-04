import LeanVerify.Transitions
namespace LeanVerify
def guildxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= guildxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

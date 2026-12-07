import LeanVerify.Transitions
namespace LeanVerify
def cabo_verde_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= cabo_verde_sovereign_aiQuotaCap
end LeanVerify

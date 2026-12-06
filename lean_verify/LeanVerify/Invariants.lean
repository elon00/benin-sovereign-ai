import LeanVerify.Transitions
namespace LeanVerify
def benin_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= benin_sovereign_aiQuotaCap
end LeanVerify

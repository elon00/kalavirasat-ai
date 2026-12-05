import LeanVerify.Transitions
namespace LeanVerify
def kalavirasat_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= kalavirasat_aiQuotaCap
end LeanVerify

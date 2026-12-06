import LeanVerify.Transitions
namespace LeanVerify
def james_prescott_joule_aiCurvePrice (supply : Nat) : Nat :=
  james_prescott_joule_aiInitialPrice + james_prescott_joule_aiSlope * supply
end LeanVerify

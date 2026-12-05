import LeanVerify.Transitions
namespace LeanVerify
def alhazen_aiCurvePrice (supply : Nat) : Nat :=
  alhazen_aiInitialPrice + alhazen_aiSlope * supply
end LeanVerify

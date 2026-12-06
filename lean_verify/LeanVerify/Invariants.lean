import LeanVerify.Transitions
namespace LeanVerify
def yoshua_bengio_aiCurvePrice (supply : Nat) : Nat :=
  yoshua_bengio_aiInitialPrice + yoshua_bengio_aiSlope * supply
end LeanVerify

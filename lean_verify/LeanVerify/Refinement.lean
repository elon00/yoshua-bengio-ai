import LeanVerify.Correctness
namespace LeanVerify
def yoshua_bengio_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (yoshua_bengio_aiDisburse yoshua_bengio_aiInitReserve 7 200).isSome = true := by decide
example : yoshua_bengio_aiDisburse yoshua_bengio_aiInitReserve 9 200 = none := by decide
example : yoshua_bengio_aiDisburse yoshua_bengio_aiInitReserve 7 600 = none := by decide
end LeanVerify

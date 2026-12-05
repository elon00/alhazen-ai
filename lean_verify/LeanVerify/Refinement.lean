import LeanVerify.Correctness
namespace LeanVerify
def alhazen_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (alhazen_aiDisburse alhazen_aiInitReserve 7 200).isSome = true := by decide
example : alhazen_aiDisburse alhazen_aiInitReserve 9 200 = none := by decide
example : alhazen_aiDisburse alhazen_aiInitReserve 7 600 = none := by decide
end LeanVerify

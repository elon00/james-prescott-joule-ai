import LeanVerify.Correctness
namespace LeanVerify
def james_prescott_joule_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (james_prescott_joule_aiDisburse james_prescott_joule_aiInitReserve 7 200).isSome = true := by decide
example : james_prescott_joule_aiDisburse james_prescott_joule_aiInitReserve 9 200 = none := by decide
example : james_prescott_joule_aiDisburse james_prescott_joule_aiInitReserve 7 600 = none := by decide
end LeanVerify

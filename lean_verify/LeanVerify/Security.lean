import LeanVerify.Invariants
namespace LeanVerify
theorem james_prescott_joule_ai_curve_price_nonzero (supply : Nat) :
    james_prescott_joule_aiCurvePrice supply > 0 := by
  unfold james_prescott_joule_aiCurvePrice james_prescott_joule_aiInitialPrice
  omega

theorem james_prescott_joule_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : james_prescott_joule_aiDisburse st caller amt = none := by
  simp [james_prescott_joule_aiDisburse, hAuth]

theorem james_prescott_joule_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : james_prescott_joule_aiDisburse st caller amt = none := by
  unfold james_prescott_joule_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify

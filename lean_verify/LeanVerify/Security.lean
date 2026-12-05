import LeanVerify.Invariants
namespace LeanVerify
theorem alhazen_ai_curve_price_nonzero (supply : Nat) :
    alhazen_aiCurvePrice supply > 0 := by
  unfold alhazen_aiCurvePrice alhazen_aiInitialPrice
  omega

theorem alhazen_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : alhazen_aiDisburse st caller amt = none := by
  simp [alhazen_aiDisburse, hAuth]

theorem alhazen_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : alhazen_aiDisburse st caller amt = none := by
  unfold alhazen_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify

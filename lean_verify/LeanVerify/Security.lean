import LeanVerify.Invariants
namespace LeanVerify
theorem yoshua_bengio_ai_curve_price_nonzero (supply : Nat) :
    yoshua_bengio_aiCurvePrice supply > 0 := by
  unfold yoshua_bengio_aiCurvePrice yoshua_bengio_aiInitialPrice
  omega

theorem yoshua_bengio_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : yoshua_bengio_aiDisburse st caller amt = none := by
  simp [yoshua_bengio_aiDisburse, hAuth]

theorem yoshua_bengio_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : yoshua_bengio_aiDisburse st caller amt = none := by
  unfold yoshua_bengio_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify

import LeanVerify.Invariants
namespace LeanVerify
theorem j_michael_bishop_ai_curve_price_nonzero (supply : Nat) :
    j_michael_bishop_aiCurvePrice supply > 0 := by
  unfold j_michael_bishop_aiCurvePrice j_michael_bishop_aiInitialPrice
  omega

theorem j_michael_bishop_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : j_michael_bishop_aiDisburse st caller amt = none := by
  simp [j_michael_bishop_aiDisburse, hAuth]

theorem j_michael_bishop_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : j_michael_bishop_aiDisburse st caller amt = none := by
  unfold j_michael_bishop_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify

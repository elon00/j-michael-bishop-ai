import LeanVerify.Correctness
namespace LeanVerify
def j_michael_bishop_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (j_michael_bishop_aiDisburse j_michael_bishop_aiInitReserve 7 200).isSome = true := by decide
example : j_michael_bishop_aiDisburse j_michael_bishop_aiInitReserve 9 200 = none := by decide
example : j_michael_bishop_aiDisburse j_michael_bishop_aiInitReserve 7 600 = none := by decide
end LeanVerify

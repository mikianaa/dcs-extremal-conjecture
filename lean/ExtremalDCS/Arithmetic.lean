module

public import Mathlib

/-! Arithmetic steps in the archived draft, §2, Corollary 3.
These statements are conditional inequalities only; deriving their hypotheses
from covering systems is a separate mathematical task. -/

public section

namespace ExtremalDCS

/-- Squaring the common-3 bound in the mixed 2–3 case. -/
theorem quadratic_common_three (x y m : ℤ)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (h : 2 * x + y ≤ 2 * m - 1) :
    8 * x * y ≤ (2 * m - 1)^2 := by
  have hsum : 0 ≤ 2 * x + y + (2 * m - 1) := by omega
  have hdiff : 0 ≤ (2 * m - 1) - (2 * x + y) := by omega
  nlinarith [sq_nonneg (2 * x - y), mul_nonneg hsum hdiff]

/-- Squaring the common-2 bound gives a stronger bound. -/
theorem quadratic_common_two (x y m : ℤ)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (h : x + 3 * y ≤ 2 * m - 1) :
    8 * x * y ≤ (2 * m - 1)^2 := by
  have hsum : 0 ≤ x + 3 * y + (2 * m - 1) := by omega
  have hdiff : 0 ≤ (2 * m - 1) - (x + 3 * y) := by omega
  nlinarith [sq_nonneg (x - 3 * y), mul_nonneg hsum hdiff, mul_nonneg hx hy]

/-- The prime-power estimate implies the same quadratic inequality. -/
theorem quadratic_prime_power (n m : ℤ) (h : n ≤ 2 * m - 3) :
    8 * n ≤ (2 * m - 1)^2 := by
  nlinarith [sq_nonneg (2 * m - 5)]

end ExtremalDCS

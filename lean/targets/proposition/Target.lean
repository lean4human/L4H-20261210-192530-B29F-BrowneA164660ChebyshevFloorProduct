import Mathlib.RingTheory.Polynomial.Chebyshev
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.Data.Rat.Floor
import Mathlib.Tactic.IntervalCases

open scoped BigOperators

/-- Sum of the rational triangle row, equivalently the integral from 0 to 1. -/
noncomputable def rowSum (m : ℕ) : ℚ :=
  ∑ j ∈ Finset.Icc 1 (m + 1),
    (Polynomial.Chebyshev.T ℚ (m : ℤ)).coeff (j - 1) / (j : ℚ)

/-- A164660(m): reduced signed numerator, with positive denominator. -/
noncomputable def a (m : ℕ) : ℤ :=
  (rowSum m).num

/-- The literal floor product; subtraction takes place in ℚ before flooring. -/
noncomputable def floorProduct (n : ℕ) : ℤ :=
  ∏ k ∈ Finset.Icc 1 n,
    (1 - 2 * (⌊(k : ℚ) ^ n / (n : ℚ)⌋ -
      ⌊((k : ℚ) ^ n - 1) / (n : ℚ)⌋) : ℤ)

/-- Browne's entire final FORMULA, including n = 1 and both equalities. -/
def claim : Prop :=
  ∀ n : ℕ, 0 < n →
    a (n + 1) = floorProduct n ∧
      floorProduct n = (-1 : ℤ) ^ (n / UniqueFactorizationMonoid.radical n)

def wishpool_target_prop : Prop := claim

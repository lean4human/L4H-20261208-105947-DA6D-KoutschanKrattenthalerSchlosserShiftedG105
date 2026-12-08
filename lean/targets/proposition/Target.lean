import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.RingTheory.Binomial

open scoped BigOperators

/-- The generalized binomial coefficient of equation (1.2). -/
noncomputable def ShiftedG105.binom (x : ℚ) (p : ℤ) : ℚ :=
  if p < 0 then 0 else Ring.choose x p.toNat

/-- The four-parameter determinant defined in Section 10. -/
noncomputable def ShiftedG105.G (α β γ δ : ℤ) (n : ℕ) : ℚ :=
  (Matrix.of fun i j : Fin n =>
    (2 : ℚ) ^ ((i : ℤ) + β) *
      ShiftedG105.binom ((i : ℚ) + 4 * (j : ℚ) + γ) (4 * (j : ℤ) + α) +
    ShiftedG105.binom (-(i : ℚ) + 4 * (j : ℚ) + δ) (4 * (j : ℤ) + α)).det

/-- The factor with index k in the product in equation (10.5). -/
noncomputable def ShiftedG105.factor (k : ℝ) : ℝ :=
  ((2 * k - 1) * (4 * k - 3) * (4 * k - 1) *
    Real.Gamma (6 * k) * Real.Gamma ((k + 3) / 4)) /
  (k * (k + 1) * (k + 2) * (3 * k - 1) *
    Real.Gamma (5 * k - 1) * Real.Gamma ((5 * k + 3) / 4))

/-- Koutschan, Krattenthaler and Schlosser, Conjecture 23, equation (10.5). -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n →
    (ShiftedG105.G 0 2 3 (-1) n : ℝ) =
      ∏ i ∈ Finset.Icc 1 n, ShiftedG105.factor (i : ℝ)

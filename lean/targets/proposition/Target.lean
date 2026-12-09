import Mathlib

open scoped BigOperators

/-- First divided difference, with its derivative value at coincident arguments. -/
noncomputable def gibiliscoIsola81DivDiff (f : ℝ → ℝ) (x y : ℝ) : ℝ :=
  if x = y then deriv f x else (f x - f y) / (x - y)

/-- The kernel c_f for the WYD(p) metric of Definition 6.2 on positive arguments. -/
noncomputable def gibiliscoIsola81Kernel (p x y : ℝ) : ℝ :=
  let a : ℝ := 1 / p
  let b : ℝ := 1 - a
  (gibiliscoIsola81DivDiff (fun t => Real.rpow t a) x y *
    gibiliscoIsola81DivDiff (fun t => Real.rpow t b) x y) / (a * b)

/-- The function h in (5.1), including the removable coincidences. -/
noncomputable def gibiliscoIsola81CurvatureTerm (p x y z : ℝ) : ℝ :=
  let c := gibiliscoIsola81Kernel p
  let logPartial := fun t : ℝ => deriv (fun s => Real.log (c s t)) z
  -- The numerator vanishes when either variable is z, so take both divided differences.
  let h1 :=
    gibiliscoIsola81DivDiff
      (fun u =>
        gibiliscoIsola81DivDiff (fun v => c u v - z * c u z * c v z) y z) x z /
      (c x z * c y z)
  let h2 :=
    (gibiliscoIsola81DivDiff (fun t => c t z) x y) ^ 2 /
      (c x y * c x z * c y z)
  let h3 := z * gibiliscoIsola81DivDiff logPartial x y
  let h4 := z * logPartial x * logPartial y
  h1 - h2 / 2 + 2 * h3 - h4

/-- The trace-one curvature in Theorem 5.3, summing over indices with multiplicity. -/
noncomputable def gibiliscoIsola81ScalarCurvature {n : ℕ} (p : ℝ)
    (spectrum : Fin n → ℝ) : ℝ :=
  (∑ i : Fin n, ∑ j : Fin n, ∑ k : Fin n,
    gibiliscoIsola81CurvatureTerm p (spectrum i) (spectrum j) (spectrum k)) -
  (∑ i : Fin n, gibiliscoIsola81CurvatureTerm p (spectrum i) (spectrum i) (spectrum i)) +
  (((n : ℝ) ^ 2 - 1) * ((n : ℝ) ^ 2 - 2)) / 4

/-- A decreasingly ordered spectrum of a positive-definite trace-one matrix. -/
def gibiliscoIsola81DensitySpectrum {n : ℕ} (spectrum : Fin n → ℝ) : Prop :=
  Antitone spectrum ∧ (∀ i : Fin n, 0 < spectrum i) ∧ (∑ i, spectrum i) = 1

/-- The paper's mixing relation for two density spectra in decreasing order. -/
def gibiliscoIsola81MoreMixed {n : ℕ} (x y : Fin n → ℝ) : Prop :=
  ∀ k : ℕ, k < n →
    let firstIndices := Finset.univ.filter (fun i : Fin n => i.val < k)
    firstIndices.sum x ≤ firstIndices.sum y

/-- Gibilisco and Isola, arXiv:math-ph/0407007v2, Conjecture 8.1. -/
def wishpool_target_prop : Prop :=
  ∃ ε : ℝ, 0 < ε ∧
    ∀ p : ℝ, 1 < p → p < 1 + ε →
      ∀ n : ℕ, 0 < n → ∀ x y : Fin n → ℝ,
        gibiliscoIsola81DensitySpectrum x → gibiliscoIsola81DensitySpectrum y →
        gibiliscoIsola81MoreMixed x y →
        gibiliscoIsola81ScalarCurvature p y ≤ gibiliscoIsola81ScalarCurvature p x

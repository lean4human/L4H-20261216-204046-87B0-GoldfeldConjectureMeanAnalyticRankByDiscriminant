import Mathlib

private def goldfeldTwist (a b : ℚ) (d : ℤ) : WeierstrassCurve ℚ where
  a₁ := 0
  a₂ := 0
  a₃ := 0
  a₄ := (d : ℚ) ^ 2 * a
  a₆ := (d : ℚ) ^ 3 * b

private def goldfeldFieldDiscriminant (d : ℤ) : ℤ :=
  if d % 4 = 1 then d else 4 * d

open scoped Classical in
private noncomputable def goldfeldFieldParameters (X : ℕ) : Finset ℤ :=
  (Finset.Icc (-(X : ℤ)) (X : ℤ)).filter fun d =>
    d ≠ 0 ∧ d ≠ 1 ∧ Squarefree d ∧ (goldfeldFieldDiscriminant d).natAbs ≤ X

private def goldfeldHasAnalyticRank (W : WeierstrassCurve ℚ) (r : ℕ) : Prop :=
  ∃ L : ℂ → ℂ,
    (∀ z : ℂ, AnalyticAt ℂ L z) ∧
    (∀ s : ℂ, (3 / 2 : ℝ) < s.re → L s = W.LSeries s) ∧
    analyticOrderAt L (1 : ℂ) = (r : ENat)

def wishpool_target_prop : Prop :=
  ∀ a b : ℚ, (goldfeldTwist a b 1).Δ ≠ 0 →
    ∃ rank : ℤ → ℕ,
      (∀ d : ℤ, d ≠ 0 → d ≠ 1 → Squarefree d →
        goldfeldHasAnalyticRank (goldfeldTwist a b d) (rank d)) ∧
      Filter.Tendsto
        (fun X : ℕ =>
          (Finset.sum (goldfeldFieldParameters X) fun d => (rank d : ℝ)) /
            ((goldfeldFieldParameters X).card : ℝ))
        Filter.atTop (nhds (1 / 2 : ℝ))

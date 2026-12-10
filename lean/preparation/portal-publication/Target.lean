import Mathlib

open Classical

noncomputable def ChuMillerTreschGammaSplitTarget.Gamma (a b : ℕ) : ℕ :=
  if ∃ x y : ℕ, a / Nat.gcd a b * x + b / Nat.gcd a b * y =
      (a / Nat.gcd a b - 1) * (b / Nat.gcd a b - 1) / 2 then 0 else 1

noncomputable def ChuMillerTreschGammaSplitTarget.zeroCount (a : ℕ → ℕ) (N : ℕ) : ℕ :=
  ((Finset.Icc 1 N).filter fun n => ChuMillerTreschGammaSplitTarget.Gamma (a (n - 1)) (a n) = 0).card

def wishpool_target_prop : Prop :=
  ∀ p : ℝ, 0 ≤ p → p ≤ 1 → ∃ a : ℕ → ℕ, StrictMono a ∧ (∀ n, 0 < a n) ∧
    (∃ (k : ℕ) (C : ℝ), ∀ n : ℕ, 1 ≤ n → (a n : ℝ) ≤ C * (n : ℝ) ^ k) ∧
    Filter.Tendsto (fun N : ℕ => (ChuMillerTreschGammaSplitTarget.zeroCount a N : ℝ) / N) Filter.atTop (nhds p)

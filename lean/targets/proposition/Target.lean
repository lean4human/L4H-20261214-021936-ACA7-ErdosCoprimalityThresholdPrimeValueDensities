import Mathlib

def wishpool_target_prop : Prop := (
let h (n : ℕ) : ℕ :=
  sInf {m : ℕ | 2 ≤ m ∧ (Finset.Icc 2 m).gcd (fun a : ℕ => a ^ n - 1) = 1}
let frequency (p X : ℕ) : ℝ :=
  (((Finset.Icc 1 X).filter (fun n => h n = p)).card : ℝ) / (X : ℝ)
∀ p : ℕ, p.Prime → ∃ δ : ℝ,
  Filter.Tendsto (frequency p) Filter.atTop (nhds δ)
)

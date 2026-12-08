import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-- The real Bessel function of the first kind of order zero. -/
noncomputable def acostaBabbJ0 (x : ℝ) : ℝ :=
  ∑' k : ℕ, (-(x ^ 2) / 4) ^ k / (k.factorial : ℝ) ^ 2

/-- The positive zeros of J₀ in increasing order, indexed from one. -/
noncomputable def acostaBabbZero : ℕ → ℝ
  | 0 => 0
  | 1 => sInf {x : ℝ | 0 < x ∧ acostaBabbJ0 x = 0}
  | n + 2 => sInf {x : ℝ | 0 < x ∧ acostaBabbZero (n + 1) < x ∧ acostaBabbJ0 x = 0}

/-- The explicit weighted display in §3, including the stated zero-mode convention. -/
noncomputable def acostaBabbKernel (α : ℝ) (M : ℕ) (x : ℝ) : ℝ :=
  if M = 0 then 1 else
    ∑ m ∈ Finset.Icc 1 M,
      (1 - (m : ℝ) / ((M : ℝ) + 1)) * (acostaBabbZero m) ^ α *
        acostaBabbJ0 (acostaBabbZero m * x)

/-- Acosta Babb, arXiv:2410.17681v1, §4, Conjecture 1. -/
def wishpool_target_prop : Prop :=
  ∀ α : ℝ, 0 ≤ α → α ≤ (1 : ℝ) / 2 →
    ∀ (M : ℕ) (x : ℝ), 0 ≤ x → x ≤ 1 → 0 ≤ acostaBabbKernel α M x

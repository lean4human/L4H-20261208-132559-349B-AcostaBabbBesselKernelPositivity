-- trureturing-ref: 6c7958c1a9364a81a5d84f1ec67bd3484a2915ea
import Target
import D5.S3.Analytic.BesselRedheffer.AcostaBabbKernelRefutation

open D5.S3.Analytic.BesselRedheffer.Defs
open D5.S3.Analytic.BesselRedheffer.AcostaBabbKernelRefutation

private theorem acostaBabbJ0_eq : acostaBabbJ0 = nbessel 0 := by
  funext x
  simp only [acostaBabbJ0, nbessel, zero_add, ascPochhammer_eval_one, pow_two]

private theorem acostaBabbZero_eq : ∀ m : ℕ, acostaBabbZero m = j m
  | 0 => rfl
  | 1 => by rw [acostaBabbZero, j, firstZero, acostaBabbJ0_eq]
  | n + 2 => by rw [acostaBabbZero, j, acostaBabbZero_eq (n + 1), acostaBabbJ0_eq]

private theorem acostaBabbKernel_eq (α : ℝ) (M : ℕ) (x : ℝ) :
    acostaBabbKernel α M x = K α M x := by
  simp only [acostaBabbKernel, K, acostaBabbZero_eq, acostaBabbJ0_eq]

private theorem acostaBabbTarget_iff :
    wishpool_target_prop ↔ D5.S3.Analytic.BesselRedheffer.AcostaBabbKernelRefutation.claim := by
  simp only [wishpool_target_prop, D5.S3.Analytic.BesselRedheffer.AcostaBabbKernelRefutation.claim,
    acostaBabbKernel_eq]

theorem wishpool_disproof : ¬ wishpool_target_prop :=
  fun h => D5.S3.Analytic.BesselRedheffer.AcostaBabbKernelRefutation.result (acostaBabbTarget_iff.mp h)

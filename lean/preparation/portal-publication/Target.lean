import Mathlib

/-- The generalized Fibonacci numbers of equation (2), at integer parameters. -/
def ACMSReciprocalTailFloor.U (s t : ℤ) : ℕ → ℤ
  | 0 => 0
  | 1 => 1
  | n + 2 => s * ACMSReciprocalTailFloor.U s t (n + 1) + t * ACMSReciprocalTailFloor.U s t n

/-- Conjecture 4.6, first clause, with convergence of the reciprocal tail. -/
def wishpool_target_prop : Prop :=
  ∀ s t : ℤ, 1 ≤ t → t < s → (s, -t) ≠ (2, -1) → ∀ n r : ℕ, 1 ≤ n → 1 ≤ r →
    Summable (fun k : ℕ => (1 : ℝ) / (ACMSReciprocalTailFloor.U s (-t) (r * (n + k)) : ℝ)) ∧
      ⌊(∑' k : ℕ, (1 : ℝ) / (ACMSReciprocalTailFloor.U s (-t) (r * (n + k)) : ℝ))⁻¹⌋ =
        ACMSReciprocalTailFloor.U s (-t) (r * n) -
          ACMSReciprocalTailFloor.U s (-t) (r * (n - 1)) - 1

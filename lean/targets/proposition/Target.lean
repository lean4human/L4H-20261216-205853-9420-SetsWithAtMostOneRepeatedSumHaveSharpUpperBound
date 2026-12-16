import Mathlib

def wishpool_target_prop : Prop :=
  ∀ ε : ℝ, 0 < ε →
    ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N →
      ∀ A : Finset ℕ, A ⊆ Finset.Icc 1 N →
        let representations (n : ℕ) : Finset (ℕ × ℕ) :=
          (A.product A).filter (fun p => p.1 ≤ p.2 ∧ p.1 + p.2 = n)
        (∀ n m : ℕ, 1 < (representations n).card →
          1 < (representations m).card → n = m) →
        (A.card : ℝ) ≤ (1 + ε) * (2 / Real.sqrt 3) * Real.sqrt (N : ℝ)

import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ), 1 ≤ n →
    ∀ (A : Finset ℝ), A.card = n →
      ∃ B : Finset ℝ, B ⊆ A ∧ Nat.log 2 n ≤ B.card ∧
        ∀ S T : Finset ℝ, S ⊆ B → T ⊆ B → S.sum id = T.sum id → S = T

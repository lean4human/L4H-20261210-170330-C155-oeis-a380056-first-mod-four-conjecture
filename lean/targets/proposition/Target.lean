import Mathlib

open scoped BigOperators

def wishpool_target_prop : Prop :=
  ∀ a : ℕ → ℤ,
    a 0 = 0 →
    (∀ n : ℕ, 1 ≤ n →
      (∑ j ∈ Finset.range (n / 2 + 1),
        (n.choose (2 * j) : ℤ) * (-4 : ℤ) ^ j * a (n - 2 * j)) = 1) →
    ∀ n : ℕ, 1 ≤ n → Int.ModEq 4 (a n) 1

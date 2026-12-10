import Mathlib

open scoped BigOperators
open Finset

/-- The degree from the first sum in (7.19) of arXiv:2506.18813v2. -/
noncomputable def TensorHighTemperature.degree (s : ℕ) {n : ℕ}
    (p : Nat.Partition n) : ℚ :=
  ∑ t : Fin s → p.parts.toFinset,
    (∏ j, ((t j : ℕ) * p.parts.count (t j : ℕ) : ℚ)) /
      ((Finset.lcm (Finset.univ.image (fun j => (t j : ℕ))) id : ℕ) : ℚ)

/-- The partition of n into ones. -/
def TensorHighTemperature.identity (n : ℕ) : Nat.Partition n where
  parts := Multiset.replicate n 1
  parts_pos := by
    intro a ha
    simpa only [(Multiset.mem_replicate.mp ha).2] using (by decide : 0 < (1 : ℕ))
  parts_sum := by
    simp only [Multiset.sum_replicate, nsmul_eq_mul, mul_one, Nat.cast_id]

/-- The partition with one part of size two and n - 2 ones. -/
def TensorHighTemperature.transposition (n : ℕ) (hn : 2 ≤ n) : Nat.Partition n where
  parts := 2 ::ₘ Multiset.replicate (n - 2) 1
  parts_pos := by
    intro a ha
    rcases Multiset.mem_cons.mp ha with heq | hmem
    · simpa only [heq] using (by decide : 0 < (2 : ℕ))
    · simpa only [(Multiset.mem_replicate.mp hmem).2] using (by decide : 0 < (1 : ℕ))
  parts_sum := by
    simp only [Multiset.sum_cons, Multiset.sum_replicate, nsmul_eq_mul, mul_one, Nat.cast_id]
    omega

/-- The exact degrees and strict ordering of the two leading classes. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (hn : 2 ≤ n) (s : ℕ), 1 ≤ s →
    TensorHighTemperature.degree s (TensorHighTemperature.identity n) = (n : ℚ) ^ s ∧
    TensorHighTemperature.degree s (TensorHighTemperature.transposition n hn) =
      ((n : ℚ) ^ s + ((n - 2 : ℕ) : ℚ) ^ s) / 2 ∧
    TensorHighTemperature.degree s (TensorHighTemperature.transposition n hn) <
      TensorHighTemperature.degree s (TensorHighTemperature.identity n) ∧
    ∀ p : Nat.Partition n,
      p ≠ TensorHighTemperature.identity n → p ≠ TensorHighTemperature.transposition n hn →
      TensorHighTemperature.degree s p <
        TensorHighTemperature.degree s (TensorHighTemperature.transposition n hn)

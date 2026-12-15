import Mathlib

def erdos18Represents (n k t : ℕ) : Prop :=
  ∃ D : Finset ℕ, D ⊆ n.divisors ∧ D.card ≤ k ∧ D.sum id = t

noncomputable def erdos18G (r n : ℕ) : ℕ :=
  sInf {t : ℕ | 0 < t ∧ ¬ erdos18Represents n r t}

noncomputable def erdos18RChampion (r n : ℕ) : Prop :=
  0 < n ∧ ∀ t : ℕ, 0 < t → t < n → erdos18G r t < erdos18G r n

def erdos18LcmUpTo (m : ℕ) : ℕ :=
  (Finset.Icc 1 m).lcm id

def wishpool_target_prop : Prop :=
  ∀ m r : ℕ, 0 < m → 0 < r → erdos18RChampion r (erdos18LcmUpTo m)

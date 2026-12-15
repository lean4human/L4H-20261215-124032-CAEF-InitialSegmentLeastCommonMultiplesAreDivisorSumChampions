import Target

private def twoDivisorSets (n : ℕ) : Finset (Finset ℕ) :=
  n.divisors.powersetCard 0 ∪ n.divisors.powersetCard 1 ∪ n.divisors.powersetCard 2

private def twoDivisorSums (n : ℕ) : Finset ℕ :=
  (twoDivisorSets n).image (fun divisors => divisors.sum id)

private theorem mem_twoDivisorSums {n t : ℕ} :
    t ∈ twoDivisorSums n ↔ erdos18Represents n 2 t := by
  simp only [twoDivisorSums, Finset.mem_image, twoDivisorSets, Finset.mem_union,
    Finset.mem_powersetCard, erdos18Represents]
  constructor
  · rintro ⟨D, h, hsum⟩
    rcases h with (⟨hsub, hcard⟩ | ⟨hsub, hcard⟩) | ⟨hsub, hcard⟩
    all_goals exact ⟨D, hsub, by omega, hsum⟩
  · rintro ⟨D, hsub, hcard, hsum⟩
    refine ⟨D, ?_, hsum⟩
    have h : D.card = 0 ∨ D.card = 1 ∨ D.card = 2 := by omega
    rcases h with h | h | h
    · exact Or.inl (Or.inl ⟨hsub, h⟩)
    · exact Or.inl (Or.inr ⟨hsub, h⟩)
    · exact Or.inr ⟨hsub, h⟩

private theorem covers_360 : Finset.Icc 1 58 ⊆ twoDivisorSums 360 := by
  decide +kernel

private theorem missing_360 : 59 ∉ twoDivisorSums 360 := by
  decide +kernel

private theorem missing_420 : 53 ∉ twoDivisorSums 420 := by
  decide +kernel

private theorem covers_420 : Finset.Icc 1 52 ⊆ twoDivisorSums 420 := by
  decide +kernel

private theorem firstMissing {n t : ℕ} (hpos : 0 < t)
    (hcovers : Finset.Icc 1 (t - 1) ⊆ twoDivisorSums n)
    (hmiss : t ∉ twoDivisorSums n) : erdos18G 2 n = t := by
  have ht : t ∈ {s : ℕ | 0 < s ∧ ¬ erdos18Represents n 2 s} :=
    ⟨hpos, fun h => hmiss (mem_twoDivisorSums.mpr h)⟩
  have hle : erdos18G 2 n ≤ t := Nat.sInf_le ht
  have hfirst : 0 < erdos18G 2 n ∧ ¬ erdos18Represents n 2 (erdos18G 2 n) :=
    Nat.sInf_mem ⟨t, ht⟩
  by_contra hne
  have hmem : erdos18G 2 n ∈ Finset.Icc 1 (t - 1) :=
    Finset.mem_Icc.mpr ⟨by omega, by omega⟩
  exact hfirst.2 (mem_twoDivisorSums.mp (hcovers hmem))

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  have hlcm : erdos18LcmUpTo 7 = 420 := by decide +kernel
  have hchamp := h 7 2 (by decide) (by decide)
  rw [hlcm] at hchamp
  have hlt := hchamp.2 360 (by decide) (by decide)
  rw [firstMissing (by decide : 0 < 59) covers_360 missing_360,
    firstMissing (by decide : 0 < 53) covers_420 missing_420] at hlt
  omega

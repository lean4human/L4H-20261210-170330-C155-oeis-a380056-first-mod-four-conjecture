import Target

theorem wishpool_solution : wishpool_target_prop := by
  intro a _ hrec n hn
  let f (j : ℕ) : ℤ :=
    (n.choose (2 * j) : ℤ) * (-4 : ℤ) ^ j * a (n - 2 * j)
  have heq : (∑ j ∈ Finset.range (n / 2 + 1), f j) = 1 := by
    simpa only [f] using hrec n hn
  have hmod : (∑ j ∈ Finset.range (n / 2 + 1), (f j : ZMod 4)) = 1 := by
    simpa only [Int.cast_sum, Int.cast_one] using
      congrArg (fun z : ℤ => (z : ZMod 4)) heq
  have hfour : (-4 : ZMod 4) = 0 := by decide
  have hother (j : ℕ) (hj : j ≠ 0) : (f j : ZMod 4) = 0 := by
    simp [f, Int.cast_mul, Int.cast_pow, hfour, hj]
  have hsingle :
      (∑ j ∈ Finset.range (n / 2 + 1), (f j : ZMod 4)) = (f 0 : ZMod 4) := by
    exact Finset.sum_eq_single 0 (fun j _ hj => hother j hj) (by simp)
  have hfinal : (a n : ZMod 4) = 1 := by
    calc
      (a n : ZMod 4) = (f 0 : ZMod 4) := by simp [f]
      _ = ∑ j ∈ Finset.range (n / 2 + 1), (f j : ZMod 4) := hsingle.symm
      _ = 1 := hmod
  exact (ZMod.intCast_eq_intCast_iff (a n) 1 4).mp (by simpa using hfinal)

-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S1.Digit.Admissibility.GrayCodeBinaryRecurrenceClosedForm

open D5.S1.Digit.Admissibility.GrayCodeBinaryRecurrenceClosedForm (a gray corr yanev_a163617)

/-- Integer correction identity from the anonymous example in the pinned upstream module. -/
private theorem correctionInt (n : ℕ) : (corr n : ℤ) = (6 * n + 1 - (-1) ^ n) / 4 := by
  rcases Nat.even_or_odd n with hn | hn
  · obtain ⟨m, rfl⟩ := hn
    rw [Even.neg_one_pow (α := ℤ) ⟨m, rfl⟩]
    push_cast
    simp [corr]
    omega
  · obtain ⟨m, rfl⟩ := hn
    rw [Odd.neg_one_pow (α := ℤ) ⟨m, rfl⟩]
    push_cast
    simp [corr]
    omega

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  change ∀ n : ℕ,
    (a n : ℤ) = (gray n : ℤ) + (6 * (n : ℤ) + 1 - (-1 : ℤ) ^ n) / 4
  intro n
  rw [← correctionInt n]
  simpa only [Nat.cast_add] using
    congrArg (fun value : ℕ => (value : ℤ)) (yanev_a163617 n)

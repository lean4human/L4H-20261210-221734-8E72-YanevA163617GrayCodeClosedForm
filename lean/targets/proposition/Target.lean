import Mathlib.Algebra.Ring.Int.Parity
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.EvenOddRec

def wishpool_target_prop : Prop :=
  let a (n : ℕ) : ℕ :=
    n.evenOddRec 0
      (fun _ value => 2 * value)
      (fun m value => 2 * value + if m % 2 = 0 then 3 else 1)
  ∀ n : ℕ,
    (a n : ℤ) = ((n ^^^ (n / 2) : ℕ) : ℤ) +
      (6 * (n : ℤ) + 1 - (-1 : ℤ) ^ n) / 4

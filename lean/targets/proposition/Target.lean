import Mathlib

/-- The least positive period of the Fibonacci sequence modulo `n`. -/
noncomputable def GoelOQ4.pisanoPeriod (n : ℕ) : ℕ :=
  sInf {k : ℕ | 0 < k ∧ ∀ m : ℕ, Nat.fib (m + k) % n = Nat.fib m % n}

/-- The least positive Fibonacci index with a term divisible by `p`. -/
noncomputable def GoelOQ4.zeroRank (p : ℕ) : ℕ :=
  sInf {k : ℕ | 0 < k ∧ p ∣ Nat.fib k}

/-- Goel, arXiv:2604.17847v3, §10, OQ4. -/
def wishpool_target_prop : Prop :=
  {r : ℕ | ∃ q : ℕ, q.Prime ∧ (2 * q + 1).Prime ∧ 5 < q ∧
    GoelOQ4.zeroRank (2 * q + 1) ∣ GoelOQ4.pisanoPeriod q ∧
    r = GoelOQ4.pisanoPeriod q / GoelOQ4.zeroRank (2 * q + 1)} =
    {r : ℕ | Odd r}

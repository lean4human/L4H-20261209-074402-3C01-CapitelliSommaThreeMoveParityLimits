import Mathlib.Algebra.GCDMonoid.Finset
import Mathlib.Topology.Instances.Real.Lemmas

open Filter Topology

/-- The positive subtractions from `S` that are legal at pile size `n`. -/
def CapitelliSommaExactParity.legalMoves (S : Finset ℕ) (n : ℕ) : Finset ℕ :=
  S.filter fun s => 0 < s ∧ s ≤ n

/-- The next player's win probability under uniform choice of legal moves. -/
noncomputable def CapitelliSommaExactParity.winProb (S : Finset ℕ) (n : ℕ) : ℝ :=
  if (CapitelliSommaExactParity.legalMoves S n).Nonempty then
    1 - (∑ s ∈ (CapitelliSommaExactParity.legalMoves S n).attach, winProb S (n - s.1)) /
      (CapitelliSommaExactParity.legalMoves S n).card
  else 0
termination_by n
decreasing_by
  have hs := (Finset.mem_filter.mp s.2).2
  omega

/-- The signed initial values summed over one prefix of length `s` for each move `s`. -/
noncomputable def CapitelliSommaExactParity.signedPrefixMean (S : Finset ℕ) : ℝ :=
  (∑ s ∈ S, ∑ r ∈ Finset.range s, (-1 : ℝ) ^ r * (1 - 2 * CapitelliSommaExactParity.winProb S r)) /
    (∑ s ∈ S, (s : ℝ))

/-- Capitelli–Somma, §4.1, the exact limits for all-odd coprime three-move sets. -/
def wishpool_target_prop : Prop :=
  ∀ S : Finset ℕ, S.card = 3 → (∀ s ∈ S, Odd s) → S.gcd id = 1 →
    Tendsto (fun n : ℕ => CapitelliSommaExactParity.winProb S (2 * n)) atTop
      (𝓝 ((1 - CapitelliSommaExactParity.signedPrefixMean S) / 2)) ∧
    Tendsto (fun n : ℕ => CapitelliSommaExactParity.winProb S (2 * n + 1)) atTop
      (𝓝 ((1 + CapitelliSommaExactParity.signedPrefixMean S) / 2))

-- trureturing-ref: 59b15e96458ae1447a920d26fff4f7e1a93dbf6b
import Target
import D5.S3.Combinatorics.Games.CapitelliSommaParityLimits

open D5.S3.Combinatorics.Games.CapitelliSommaAllOddNonconvergence (legalMoves winProb b)
open D5.S3.Combinatorics.Games.CapitelliSommaParityLimits
  (signedPrefixMean parityLimits_and_rational_prefix)

private theorem winProb_eq_upstream (S : Finset ℕ) (n : ℕ) :
    CapitelliSommaExactParity.winProb S n = winProb S n := by
  have sameLegalMoves (m : ℕ) : CapitelliSommaExactParity.legalMoves S m = legalMoves S m := rfl
  induction n using Nat.strong_induction_on with
  | h n ih =>
    rw [CapitelliSommaExactParity.winProb, winProb, sameLegalMoves]
    split_ifs
    · congr 2
      apply Finset.sum_congr rfl
      intro s _
      have hs := (Finset.mem_filter.mp s.2).2
      exact ih _ (by omega)
    · rfl

private theorem signedPrefixMean_eq_upstream (S : Finset ℕ) :
    CapitelliSommaExactParity.signedPrefixMean S = signedPrefixMean S := by
  simp only [CapitelliSommaExactParity.signedPrefixMean, signedPrefixMean, b, winProb_eq_upstream]

theorem wishpool_solution : wishpool_target_prop := by
  intro S _ hOdd hgcd
  simpa only [winProb_eq_upstream, signedPrefixMean_eq_upstream] using
    (parityLimits_and_rational_prefix hOdd hgcd).1

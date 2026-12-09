# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Capitelli–Somma §4.1: Exact Parity Limits for All-Odd Three-Move Subtraction Games

## Original statement

    What are the exact even and odd subsequence limits of the win probabilities for every three-element set $S$ of positive odd subtractions with $\gcd S=1$? The Lean target asserts the following finite-prefix formula for both limits.
    
    $$
    L(S)=\frac{\displaystyle\sum_{s\in S}\sum_{r=0}^{s-1}(-1)^r(1-2a_r^S)}{\displaystyle\sum_{s\in S}s},\qquad
    \lim_{n\to\infty}a_{2n}^S=\frac{1-L(S)}2,\qquad
    \lim_{n\to\infty}a_{2n+1}^S=\frac{1+L(S)}2.
    $$

## Source or original work

    Nicolás Capitelli and Francisco Somma, On Sequences Arising from Randomizing Subtraction Games, arXiv:2405.19593v1 (30 May 2024), DOI 10.48550/arXiv.2405.19593. Section 4.1 (p. 9) proposes finding the limits for particular sets and throughout the three-element case. Section 3 (pp. 7–9) supplies the coprime setting and identifies the all-odd gap. Theorem 3.2 gives the limit $1/2$ when there is an even move. The subsequent TrureTuring theorem gives the finite-prefix formula for every finite all-odd set of gcd one, including any particular set satisfying these conditions.

## Definitions and assumptions

    The game uses a single pile. At size $n$, the next player removes a uniformly chosen element of $A_n=\{s\in S:0<s\le n\}$ and loses if $A_n$ is empty. Write $a_n^S$ for that player’s probability of winning. Thus the initial values and all later values are determined by the same recurrence.
    
    $$
    a_n^S=\begin{cases}
    0,& A_n=\varnothing,\\
    1-\dfrac{1}{|A_n|}\displaystyle\sum_{s\in A_n}a_{n-s}^S,& A_n\ne\varnothing.
    \end{cases}
    $$

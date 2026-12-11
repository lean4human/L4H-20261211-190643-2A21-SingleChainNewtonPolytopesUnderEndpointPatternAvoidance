# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Single-chain Newton polytopes under endpoint pattern avoidance

## Original statement

    For every $n$ and every comparable pair $u\le w$ in the strong Bruhat order on $S_n$, suppose that $u$ avoids the pattern $1324$ and $w$ avoids the pattern $4231$. Prove that the Postnikov–Stanley polynomial $D_u^w$ has a single-chain Newton polytope. In other words, show that there exists a saturated chain $C$ from $u$ to $w$ such that $\operatorname{supp}(m_C)=\operatorname{supp}(D_u^w)$.

## Source or original work

    Kian C. Shah, A counterexample to the conjecture on single-chain Newton polytopes of Postnikov–Stanley polynomials, arXiv version one, 27 November 2026. Conjecture Three dot Four, printed page seven. Section Five, Open Problems and Perspectives, the request to prove Conjecture Three dot Four in Open Problem Two, printed page twelve.

## Definitions and assumptions

    Use one-line notation for permutations. In the strong Bruhat order on $S_n$, a cover swaps entries in positions $a<b$ of a permutation $v$ when $v(a)<v(b)$ and there is no position strictly between $a$ and $b$ whose value lies strictly between $v(a)$ and $v(b)$. A saturated chain consists of successive covers from $u$ to $w$.
    
    For an occurrence of a pattern in a permutation, select entries at strictly increasing positions with the same relative order as the pattern. The permutation avoids the pattern when it has no such occurrence.
    
    The label of a cover at positions $a<b$ is $x_a+x_{a+1}+\cdots+x_{b-1}$. The weight $m_C$ of a saturated chain $C$ is the product of its labels. With $k=\ell(w)-\ell(u)$, where $\ell$ is the inversion count, define
    $$
    D_u^w=\frac{1}{k!}\sum_C m_C,
    $$
    where the sum ranges over all saturated chains from $u$ to $w$. The support of a polynomial is the set of exponent vectors of its monomials with nonzero coefficient.

# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Polynomial growth for prescribed Gamma-label densities

## Original statement

    For every real $p\in[0,1]$, does there exist a strictly increasing sequence $(a_n)_{n\ge 0}$ of positive integers with polynomial growth and limiting proportion $p$ of adjacent pairs of label $0$? More precisely, require both
    $$
    \lim_{N\to\infty}\frac{\#\{1\le n\le N:\Gamma(a_{n-1},a_n)=0\}}{N}=p
    $$
    and $a_n\le Cn^k$ for every integer $n\ge 1$, for some nonnegative integer $k$ and real constant $C$.

## Source or original work

    Hùng Việt Chu, Steven J. Miller and Garrett Tresch, Problems Regarding a Pair of Diophantine Equations, arXiv:2512.12681v1, 14 December 2025. DOI 10.48550/arXiv.2512.12681. §3.4, p. 11, the growth question beginning “Is there a construction involving a strictly increasing sequence”. Corollary 2.6, p. 5, specifies the split for every p ∈ [0, 1].

## Definitions and assumptions

    For positive integers $a,b$, let $g=\gcd(a,b)$, $A=a/g$ and $B=b/g$. Define $\Gamma(a,b)=0$ if the equation
    $$
    Ax+By=\frac{(A-1)(B-1)}{2}
    $$
    has a solution in nonnegative integers $x,y$, and $\Gamma(a,b)=1$ otherwise. The sequence starts at $a_0$, so its first adjacent pair is $(a_0,a_1)$.

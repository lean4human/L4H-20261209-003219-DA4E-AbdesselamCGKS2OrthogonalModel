# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Abdesselam’s coefficient-wise Griffiths–Kelly–Sherman second inequality conjecture for the O(N) model

## Original statement

    Let $N\ge 3$ be an integer and choose any finite set of $p$ sites, labelled $1,\ldots,p$. Put $E=\{(i,j):1\le i<j\le p\}$. The spins $\sigma_i$ are independent and each has the unique $O(N)$-invariant Borel probability measure on the unit sphere $S^{N-1}\subset\mathbb R^N$. For $c\in\mathbb N^E$ write
    $$
    M(c)=\mathbb E\!\left[\prod_{(i,j)\in E}(\sigma_i\cdot\sigma_j)^{c_{ij}}\right].
    $$
    For every $m\ge 0$, every $V\in\mathbb N^{m\times E}$, every $a,b\in\mathbb N^E$, and every $\gamma\in\mathbb N^m$, prove that
    $$
    \sum_{\substack{\alpha,\beta\in\mathbb N^m\\\alpha+\beta=\gamma}}
    \left(\prod_{i=1}^m \binom{\gamma_i}{\alpha_i}\right)
    \bigl[M(a+b+\alpha V)M(\beta V)-M(a+\alpha V)M(b+\beta V)\bigr]
    \ge 0.
    $$
    
    Here $(\alpha V)_e=\sum_{i=1}^m\alpha_i V_{i,e}$ and all multi-index sums are componentwise.

## Source or original work

    Abdelmalek Abdesselam, Non-Abelian correlation inequalities and stable determinantal polynomials, arXiv:2207.07603v2 (2 August 2022), Section 1, Conjecture 1.1, O(N) clause.

## Definitions and assumptions

    The ambient real Euclidean space has dimension $N\in\mathbb N$ with $N\ge 3$. The spin law is the free product probability measure. The rows of $V$ are arbitrary nonnegative integer exponents on all unordered pairs of distinct sites. The convention is $\mathbb N=\{0,1,\ldots\}$, with empty products equal to one and empty sums equal to zero.

# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Koutschan–Krattenthaler–Schlosser Conjecture 23, equation (10.5) on a shifted determinant

## Original statement

    The conjecture asserts that, for every integer $n\ge1$, the determinant with shifts $(0,2,3,-1)$ has the following value.
    
    $$
    G_{0,2,3,-1}(n)
    =\prod_{k=1}^{n}
    \frac{(2k-1)(4k-3)(4k-1)\,\Gamma(6k)\,\Gamma\!\left(\frac{k+3}{4}\right)}
    {k(k+1)(k+2)(3k-1)\,\Gamma(5k-1)\,\Gamma\!\left(\frac{5k+3}{4}\right)}.
    $$

## Source or original work

    Christoph Koutschan, Christian Krattenthaler, and Michael J. Schlosser. Determinant evaluations inspired by Di Francesco’s determinant for twenty-vertex configurations. arXiv:2401.08481v1, 16 January 2024. [§10, Conjecture 23, equation (10.5), p. 33](https://arxiv.org/html/2401.08481v1#S10.E5).

## Definitions and assumptions

    For integer shifts $\alpha,\beta,\gamma,\delta$ and an integer $n\ge1$, define the rational determinant by
    
    $$
    G_{\alpha,\beta,\gamma,\delta}(n)=
    \det_{0\le i,j<n}\left(
    2^{i+\beta}\binom{i+4j+\gamma}{4j+\alpha}
    +\binom{-i+4j+\delta}{4j+\alpha}
    \right).
    $$
    
    For $x\in\mathbb{Q}$ and $p\in\mathbb{Z}$, use the generalized binomial coefficient of equation (1.2).
    
    $$
    \binom{x}{p}=
    \begin{cases}
    \dfrac{\prod_{r=0}^{p-1}(x-r)}{p!},&p\ge0,\\
    0,&p<0.
    \end{cases}
    $$
    
    The product in the binomial definition is empty when $p=0$ and then equals $1$. In (10.5), $\Gamma$ is the Euler gamma function and the determinant value is viewed in $\mathbb{R}$.

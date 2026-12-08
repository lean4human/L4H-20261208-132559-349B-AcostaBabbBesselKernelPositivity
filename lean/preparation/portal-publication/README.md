# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Acosta Babb’s Conjecture 1 on weighted Bessel kernel nonnegativity

## Original statement

    For integers $M\geq1$, define
    $$
    K_M^\alpha(x)=\sum_{m=1}^M\left(1-\frac{m}{M+1}\right)j_m^\alpha J_0(j_mx).
    $$
    Set $K_0^\alpha(x)=1$. Is $K_M^\alpha(x)\geq0$ for every real $0\leq\alpha\leq\frac12$, every integer $M\geq1$, and every $x\in[0,1]$? The zero-mode convention also gives nonnegativity for $M=0$.

## Source or original work

    Ryan L. Acosta Babb, A partial converse to the Riemann–Lebesgue lemma for Bessel–Fourier series of order zero, arXiv:2410.17681v1 (23 October 2024), §4, Conjecture 1, p. 10.

## Definitions and assumptions

    $J_0$ is the Bessel function of the first kind of order zero. For $m\geq1$, $j_m$ is its $m$th positive zero in increasing order. The paper takes $\mathbb N=\{1,2,\ldots\}$ and separately defines $K_0^\alpha$. The claim uses the explicit weighted formula of §3. In the printed partial sum $S_m^\alpha=\sum_{k=1}^m j_m^\alpha J_0(j_kx)$, replacing the weight $j_m^\alpha$ by $j_k^\alpha$ makes the displayed Cesàro identity hold for $M\geq1$.

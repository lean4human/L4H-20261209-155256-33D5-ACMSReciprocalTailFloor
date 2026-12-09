# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Amdeberhan–Chen–Moll–Sagan Conjecture 4.6 on generalized Fibonacci reciprocal tails (first clause)

## Original statement

    Show that the real series below converges and that the floor of its reciprocal is given by
    $$
    \left\lfloor\left(\sum_{k=n}^{\infty}\frac{1}{U_{rk}}\right)^{-1}\right\rfloor
    =U_{rn}-U_{r(n-1)}-1.
    $$

## Source or original work

    Tewodros Amdeberhan, Xi Chen, Victor H. Moll, and Bruce E. Sagan. Generalized Fibonacci polynomials and Fibonomial coefficients. arXiv:1306.6511v2 (2013). Annals of Combinatorics 18 (2014), 541–562. DOI 10.1007/s00026-014-0242-9. §4, arXiv v2 p. 13 (PDF p. 13), Conjecture 4.6, first displayed identity. The recurrence and positive-index convention are in §1, p. 2, equation (2) and the opening paragraph.

## Definitions and assumptions

    Let $s,t\in\mathbb Z$ satisfy $s>t\ge 1$ and $(s,-t)\ne(2,-1)$. Let $n,r\in\mathbb Z_{>0}$. Write $U_j=\{j\}_{s,-t}$ for the integer sequence defined by
    $$
    U_0=0,\qquad U_1=1,\qquad U_{j+2}=sU_{j+1}-tU_j\quad(j\ge 0).
    $$

# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Goldfeld’s Conjecture on Mean Analytic Rank by Quadratic-Field Discriminant

## Original statement

    Prove that the mean analytic rank, with the bound on the absolute quadratic-field discriminant, satisfies the following limit.
    
    $$\lim_{X\to\infty}\frac{1}{\#F_X}\sum_{d\in F_X}r_{\mathrm{an}}(E^{(d)})=\frac12.$$

## Source or original work

    Dorian Goldfeld, Conjectures on elliptic curves over quadratic fields (1979), pp. 108–118. DOI 10.1007/BFb0062705. Section B, Conjecture (B), printed p. 113.

## Definitions and assumptions

    Fix an elliptic curve $E/\mathbb Q$ with a short Weierstrass equation $y^2=x^3+ax+b$, where $a,b\in\mathbb Q$ and $4a^3+27b^2\ne0$. For a nonzero integer $d$, write $E^{(d)}$ for the quadratic twist with equation $y^2=x^3+d^2ax+d^3b$.
    
    For squarefree $d\notin\{0,1\}$, let $D(d)=\operatorname{disc}(\mathbb Q(\sqrt d))$. It equals $d$ when $d\equiv1\pmod 4$ and $4d$ otherwise. Set $F_X=\{d\in\mathbb Z:d\notin\{0,1\},\ d\text{ squarefree},\ |D(d)|\le X\}$. This counts both real and imaginary quadratic fields.
    
    Let $r_{\mathrm{an}}(E^{(d)})$ be the order of vanishing at $s=1$ of the entire continuation of the Hasse–Weil L-series of $E^{(d)}$ from $\operatorname{Re}(s)>3/2$.

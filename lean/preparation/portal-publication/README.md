# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Browne’s A164660 conjecture on Chebyshev row numerators and a floor product

## Original statement

    For $m\ge 0$, let $T_m(X)$ be the Chebyshev polynomial of the first kind over $\mathbb Q$, determined by $T_0=1$, $T_1=X$ and $T_{m+2}=2XT_{m+1}-T_m$. Define
    
    $$S_m=\sum_{j=1}^{m+1}\frac{[X^{j-1}]T_m(X)}{j},\qquad a(m)=\operatorname{num}(S_m).$$
    
    Here $[X^{j-1}]T_m(X)$ is the coefficient of $X^{j-1}$ in $T_m$, and $\operatorname{num}$ is the signed numerator in lowest terms with positive denominator. Thus $S_m=\int_0^1 T_m(x)\,dx$, and $a(m)$ is the term of OEIS A164660 at index $m$, starting at index 0. For each positive integer $n$, define the integer product
    
    $$P(n)=\prod_{k=1}^{n}\left(1-2\left(\left\lfloor\frac{k^n}{n}\right\rfloor-\left\lfloor\frac{k^n-1}{n}\right\rfloor\right)\right).$$
    
    Each floor is applied to a rational quotient, with the subtraction in $k^n-1$ performed before division. Let $\operatorname{rad}(n)$ be the product of the distinct primes dividing $n$, with $\operatorname{rad}(1)=1$. The exponent $n/\operatorname{rad}(n)$ is a natural number and gives OEIS A003557 at $n$.
    
    Prove both equalities for every $n\ge 1$.
    
    $$a(n+1)=P(n),\qquad P(n)=(-1)^{n/\operatorname{rad}(n)}.$$

## Source or original work

    OEIS A164660, revision 19 (2 October 2023), third and final FORMULA entry, signed Anthony Browne on 29 May 2016. Browne states the conjecture $a(n+1)=\prod_{k=1}^{n}\left(1-2\left(\left\lfloor\frac{k^n}{n}\right\rfloor-\left\lfloor\frac{k^n-1}{n}\right\rfloor\right)\right)=(-1)^{\mathrm{A003557}(n)}$ for $n>0$. Wolfdieter Lang introduced the sequence of reduced Chebyshev integral numerators.

## Definitions and assumptions

    The Chebyshev index $m$ is a nonnegative integer, and the product index $n$ is a positive integer. Take both floors in the rational quotients and use the signed reduced numerator with positive denominator. The quotient $n/\operatorname{rad}(n)$ is a natural number, with $\operatorname{rad}(1)=1$.

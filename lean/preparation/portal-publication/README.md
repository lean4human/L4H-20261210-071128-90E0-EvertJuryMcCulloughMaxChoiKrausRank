# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Maximum Choi–Kraus rank of jointly completely positive matrix products with units (Evert–Jury–McCullough, Question 1)

## Original statement

    For every positive integer $n$, show that the maximum Choi–Kraus rank is $n^3$ in each of these two classes of jointly completely positive complex bilinear products $\Phi\colon M_n(\mathbb{C})\times M_n(\mathbb{C})\to M_n(\mathbb{C})$.
    
    1. Products admitting a left unit.
    2. Products admitting a two-sided unit.
    
    In each class, prove that every product has Choi–Kraus rank at most $n^3$ and that some product has Choi–Kraus rank exactly $n^3$.

## Source or original work

    Eric Evert, Michael T. Jury and Scott McCullough, Completely Positive Matrix Products, arXiv:2607.13251v1 (2026), DOI 10.48550/arXiv.2607.13251. §5.3, Question 1, both clauses, printed p. 22 (PDF p. 22).

## Definitions and assumptions

    A product $\Phi$ is jointly completely positive if, for every positive integer $\ell$ and every pair of positive semidefinite block matrices $A=[A_{ij}]$ and $B=[B_{st}]$ in $M_\ell(M_n(\mathbb{C}))$, the block matrix
    $$
    \bigl[\Phi(A_{ij},B_{st})\bigr]_{(i,s),(j,t)}
    $$
    is positive semidefinite.
    
    The Choi–Kraus rank is the least nonnegative integer $N$ for which there are matrices $V_k\in\mathbb{C}^{n^2\times n}$ with
    $$
    \Phi(X,Y)=\sum_{k=1}^N V_k^*(X\otimes Y)V_k
    $$
    for all $X,Y\in M_n(\mathbb{C})$. Here $V_k^*$ is the conjugate transpose, $\otimes$ is the Kronecker product, and the sum for $N=0$ is zero.
    
    A left unit is a matrix $L\in M_n(\mathbb{C})$ with $\Phi(L,Y)=Y$ for every $Y\in M_n(\mathbb{C})$. A two-sided unit is a single matrix $T\in M_n(\mathbb{C})$ with $\Phi(T,Y)=Y$ and $\Phi(X,T)=X$ for every $X,Y\in M_n(\mathbb{C})$. The unit matrices may be arbitrary complex matrices subject to these identities.

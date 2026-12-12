# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The Quaternionic Crouzeix Problem

## Original statement

    Does there exist a real constant $R_{\mathbb H}$ such that
    $$
    \|p(A)\|\le R_{\mathbb H}\sup_{z\in W_{\mathbb H}(A)} |p(z)|
    $$
    for every $d\in\mathbb N$, every $A\in M_d(\mathbb H)$, every $n\in\mathbb N$, and every choice of $a_0,\ldots,a_n\in\mathbb H$ in $p(z)=\sum_{k=0}^{n}a_k z^k$?
    
    Krishna conjectures that $R_{\mathbb H}=8$ works.

## Source or original work

    K. Mahesh Krishna, Quaternionic Buzano-Dragomir Inequality and Deutsch Entropic Uncertainty Principle, 2026, arXiv version one. Section Three, Problem Three dot Two, page twelve.

## Definitions and assumptions

    On the standard right quaternionic Hilbert space $\mathbb H^d$, use $\langle x,y\rangle=\sum_{i=1}^{d}\overline{x_i}y_i$ and $\|x\|_2=(\sum_{i=1}^{d}|x_i|^2)^{1/2}$, where $|\cdot|$ is the quaternionic modulus. The numerical range and operator norm are
    $$
    W_{\mathbb H}(A)=\{\langle x,Ax\rangle:x\in\mathbb H^d,\ \|x\|_2=1\},
    \qquad \|B\|=\sup_{\|x\|_2\le 1}\|Bx\|_2.
    $$
    For matrix evaluation, place each coefficient on the left, so $p(A)=\sum_{k=0}^{n}(a_k I_d)A^k$, with $a_k I_d$ the diagonal matrix with entry $a_k$ on every diagonal position. In dimension zero the supremum of the empty set of nonnegative values is taken to be zero.

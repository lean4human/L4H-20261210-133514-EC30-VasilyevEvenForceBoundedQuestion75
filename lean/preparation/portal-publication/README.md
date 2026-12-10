# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Vasilyev’s Question 7.5 on whether the even numbers are force-bounded

## Original statement

    Is the set $2P$ of positive even integers force-bounded? In other words, does every $S\subseteq 2P$ give a bounded orbit from every positive starting point? The proposition in question is
    $$
    \forall S\subseteq 2P,\quad\forall x\in P,\quad
    \exists M\in\mathbb N_0,\quad\forall n\in\mathbb N_0,\quad T_S^n(x)\le M.
    $$

## Source or original work

    Oleg Vasilyev, Up or down at every integer: Collatz-type maps of arbitrary sets and the up-down graph, arXiv:2611.20344v2 (18 November 2026). §7, Question 7.5 under “Families,” printed and PDF p. 33, “Is 2ℕ force-bounded?” Question 7.5 begins on p. 32. Definition 1.1 and boundedness are on p. 2, and the definition of force-boundedness and the graph equivalence are on p. 8.

## Definitions and assumptions

    Let $P=\{1,2,3,\ldots\}$ be the positive integers, $2P=\{2k:k\in P\}$ the positive even integers, and $\mathbb N_0=\{0,1,2,\ldots\}$. For $S\subseteq P$ and $x\in P$, define
    $$
    U(x)=\left\lceil\frac{3x}{2}\right\rceil,\qquad
    D(x)=\left\lceil\frac{x}{2}\right\rceil,\qquad
    T_S(x)=
    \begin{cases}
    U(x) & x\in S,\\
    D(x) & x\notin S.
    \end{cases}
    $$
    Write $T_S^n$ for the $n$-fold iterate, with $T_S^0$ the identity. A set $B\subseteq P$ is force-bounded if every $T_S$ with $S\subseteq B$ has all of its orbits eventually periodic. For a map on the positive integers, an orbit is eventually periodic exactly when its values are bounded above. The bound $M$ may depend on $S$ and $x$.

# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Parzygnat’s conjecture that two-qubit conditional domains are C∗-subalgebras

## Original statement

    Let the first and second qubit algebras be $\mathcal A=M_2(\mathbb C)$ and $\mathcal B=M_2(\mathbb C)$. For a joint density matrix $\nu$, write $\rho=\operatorname{Tr}_B(\nu)$ and $\sigma=\operatorname{Tr}_A(\nu)$ for its marginals. Define the conditional domains by
    $$
    \begin{aligned}
    B_\nu &= \{ B\in\mathcal B : [\rho,\operatorname{Tr}_B(\nu(I_2\otimes B))]=0 \},\\
    A_\nu &= \{ A\in\mathcal A : [\sigma,\operatorname{Tr}_A((A\otimes I_2)\nu)]=0 \}.
    \end{aligned}
    $$
    For every $\nu$ with both $\rho$ and $\sigma$ invertible, are $B_\nu$ and $A_\nu$ both $C^*$-subalgebras of their respective matrix algebras?

## Source or original work

    Arthur J. Parzygnat, Conditional Distributions for Quantum Systems, QPL 2021, EPTCS 343 (2021), pp. 1–13, doi:10.4204/EPTCS.343.1, arXiv:2102.01529v3. §5, footnote 13 after Example 5.10, printed and PDF p. 10. The two domains are defined in Definition 5.5, Eq. (5.7), on the same page. The marginal assumptions are in Corollary 4.5, p. 6.

## Definitions and assumptions

    The joint matrix $\nu$ is positive semidefinite with ordinary matrix trace $1$. The partial traces $\operatorname{Tr}_A$ and $\operatorname{Tr}_B$ sum over the first and second qubit, respectively. Here $I_2$ is the identity matrix and $[X,Y]=XY-YX$. Each conditional domain contains the identity by Lemma 5.8.

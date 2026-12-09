# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Real-rootedness of the h*-polynomial of every integral polymatroid (Thawinrak Conjecture 6.3)

## Original statement

    Let $P\subseteq\mathbb{R}^n$ be an integral polymatroid. With its rank function $r:2^{[n]}\to\mathbb{Z}_{\ge 0}$, the polytope is
    $$P=\left\{x\in\mathbb{R}_{\ge 0}^{n}:\sum_{i\in A}x_i\le r(A)\text{ for all }A\subseteq[n]\right\}.$$
    
    Let $d=\dim P$ be its affine dimension. The Ehrhart $h^*$-polynomial $h_P^*(t)$ is defined by
    $$\sum_{m\ge 0}|mP\cap\mathbb{Z}^{n}|t^m=\frac{h_P^*(t)}{(1-t)^{d+1}}.$$
    
    The conjecture is that for every such $P$, every complex zero of $h_P^*(t)$ is real.

## Source or original work

    Warut Thawinrak, Preorder-Filter Polytopes: Lattice-Point Enumeration, Magic Positivity, and Beyond, arXiv:2612.13314v1, 8 December 2026. §6, Conjecture 6.3, p. 24.

## Definitions and assumptions

    The rank function $r:2^{[n]}\to\mathbb{Z}_{\ge 0}$ is normalized, monotone, and submodular. Thus $r(\varnothing)=0$, $r(A)\le r(B)$ whenever $A\subseteq B$, and $r(A\cup B)+r(A\cap B)\le r(A)+r(B)$ for all $A,B\subseteq[n]$.

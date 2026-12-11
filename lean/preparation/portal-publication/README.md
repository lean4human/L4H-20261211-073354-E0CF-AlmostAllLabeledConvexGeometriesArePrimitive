# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Are almost all labeled convex geometries primitive?

## Original statement

    For each positive integer $n$, fix the labeled ground set $X_n=\{0,1,\ldots,n-1\}$. Let $c_n$ count all convex geometries on $X_n$, and let $p_n$ count the primitive ones. Each distinct family of convex sets on $X_n$ is counted once, even if two such families are isomorphic. Does the proportion of primitive geometries tend to one?
    $$\lim_{n\to\infty}\frac{p_n}{c_n}=1\;?$$

## Source or original work

    Domenico Cantone, Jean-Paul Doignon, Alfio Giarlotta, and Stephen Watson, Resolutions of Convex Geometries, first arXiv version, March 2021. Section Six, fourth item, labeled case, page twenty-seven.

## Definitions and assumptions

    A convex geometry on $X_n$ is a family $\mathcal G$ of subsets of $X_n$ that contains $\varnothing$, is closed under binary intersections, and has an extension axiom. For every $A\in\mathcal G$ with $A\ne X_n$, some $x\in X_n\setminus A$ satisfies $A\cup\{x\}\in\mathcal G$. The full power set is one such family, so $c_n>0$.
    
    A geometry is primitive if it cannot be obtained as a nontrivial resolution in the authors' sense. A nontrivial resolution has a base with at least two points and at least one fiber with at least two points. Equivalently, by the paper's closed-set criterion for shrinkability, $\mathcal G$ is primitive if no subset $S\subseteq X_n$ with $1<|S|<n$ satisfies both of the following conditions.
    
    - For every $G\in\mathcal G$, if $G\cap S\ne S$, then $G\setminus S\in\mathcal G$.
    - For every $G,H\in\mathcal G$, if $G\cap S\ne\varnothing$ and $G\setminus S\in\mathcal G$, then $(G\setminus S)\cup(H\cap S)\in\mathcal G$.

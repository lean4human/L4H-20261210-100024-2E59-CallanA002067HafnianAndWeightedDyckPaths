# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Callan’s A002067 Conjectures on the Hafnian and Weighted Dyck Paths

## Original statement

    Let $a:\mathbb{N}\to\mathbb{N}$ satisfy $a(0)=1$ and, for every $n\ge 1$,
    $$
    a(n)=\sum_{k=0}^{n-1}\binom{2n}{2k}\,a(k)\,a(n-k-1).
    $$
    
    Let $H_n$ be the hafnian of the array $u(i,j)=i$ for $1\le i<j\le 2n$. Thus $H_n$ is the sum over all perfect matchings of $\{1,\ldots,2n\}$, with each matching weighted by the product of $\min(i,j)$ over its pairs $\{i,j\}$.
    
    Let $D_n$ be the sum over all Dyck paths from $(0,0)$ to $(2n,0)$ with steps $(1,1)$ and $(1,-1)$ and nonnegative height throughout. The weight of a path $P$ is $\prod_{j:\,\text{step }j\text{ is up}} j\,h_P(j)$, where $j$ is the one-based step index and $h_P(j)$ is the height immediately after step $j$.
    
    Prove that the recurrence with its initial value has a solution and that every such solution satisfies $a(n)=H_n$ and $a(n)=D_n$ for every $n\ge 0$.

## Source or original work

    David Callan, The On-Line Encyclopedia of Integer Sequences, A002067, COMMENTS, “Conjectures” (21 July 2017).

## Definitions and assumptions

    Empty products equal $1$. At $n=0$ the empty matching and the empty Dyck path each contribute weight $1$.

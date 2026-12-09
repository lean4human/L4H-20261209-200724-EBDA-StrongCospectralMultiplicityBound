# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    A multiplicity bound for strongly cospectral vertices in connected simple graphs (Monterde)

## Original statement

    Let $G$ be any finite connected simple unweighted undirected graph on $n$ vertices, and let $A(G)$ be its real adjacency matrix. Let $m(G)$ be the largest multiplicity of an eigenvalue of $A(G)$. If $S\subseteq V(G)$ is a set of pairwise strongly cospectral vertices with respect to $A(G)$, must
    
    $$|S|\le \frac{n}{m(G)}$$
    
    hold for every such graph and every such set?

## Source or original work

    Monterde, arXiv:2111.01265v2, §3, p. 15, immediately after Theorem 3.11. This target takes the ordinary-adjacency case of the proposed general extension, with simple unweighted graphs and the paper’s standing connectedness assumption. In Definition 1.2 this is the case $\alpha=\beta=0$ and $\gamma=1$.

## Definitions and assumptions

    For each real eigenvalue $\theta$ of $A(G)$, write $E_\theta$ for the orthogonal projector onto $\ker(A(G)-\theta I)$ and $e_u$ for the coordinate vector at $u$. Strong cospectrality of $u$ and $v$ means that for each $\theta$ there is a sign $s_\theta\in\{-1,1\}$ with $E_\theta e_u=s_\theta E_\theta e_v$. The sign may depend on the pair and the eigenvalue. The eigenvalue multiplicity is the real dimension of its eigenspace. The bound is interpreted in $\mathbb{R}$.

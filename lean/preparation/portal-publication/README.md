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

## Source attribution

Authors: Hermie Monterde

Location: arXiv:2111.01265v2, §3, p. 15, opening paragraph immediately after Theorem 3.11, final clause of “It would be interesting to check whether …”

Registration kind: `written-result`

Árnadóttir and Godsil established the normal Cayley bound. Monterde posed the general extension on p. 15. In the same version, Corollary 6.9(1) and Lemma 2.9(1) imply the ordinary-adjacency counterexample on the complete bipartite graph with part sizes two and three. TrureTuring supplies the formal disproof.

Previous manuscript commit: `2b20608c4682ac8ae6390540e4828ddd225ecf46`

## 中文题面

设 $G$ 是任意有限连通简单无权无向图，有 $n$ 个顶点。记 $A(G)$ 为实邻接矩阵，$m(G)$ 为 $A(G)$ 的特征值的最大重数。若 $S\subseteq V(G)$ 中的顶点关于 $A(G)$ 两两强共谱，是否对每个这样的 $G$ 和 $S$ 都有

$$|S|\le \frac{n}{m(G)}$$

成立？

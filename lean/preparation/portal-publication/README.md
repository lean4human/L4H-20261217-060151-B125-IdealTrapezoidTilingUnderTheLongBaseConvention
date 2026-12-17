# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Zhang’s Ideal Trapezoid Tiling Conjecture under the Long Base Convention

## Original statement

    Let $a,b,c$ satisfy the tile assumptions below. For every ideal trapezoid with short base $x>0$ and equal legs of length $\ell>0$, set $y=x+\ell$, the length of the long base. Zhang’s Conjecture 5, read with the definitions in Section 2.2 of version 4, asserts that the trapezoid can be tiled by finitely many congruent copies of the tile with sides $a,b,c$ if and only if
    $$x>c^2-a-b \quad\text{and}\quad y=abk \text{ for some } k\in\mathbb{Z}.$$
    The inequality is over real lengths.
    
    Figure 2 on page 4 of version 4 labels the leg $AD$ with $ab$. The proof of Proposition 3 on page 5 also uses $y$ for the leg. The definition on page 3 assigns $y$ to the long base. Version 1 uses the leg convention in Section 2.2. Under that convention the divisibility test is $\ell=abk$ for some integer $k$, a different condition on the same trapezoid.
    
    The construction in Figure 2 and the proof of Lemma 1 on page 4 refute the necessary direction. Take $x=a^2+b^2$ and $\ell=ab$, and put $E$ on $DC$ so that $DE=a^2$ and $EC=b^2$. The long base $AB$ has length $a^2+b^2+ab=c^2$. At $D$ and $C$ the interior angles are $120^\circ$, so the cosine law gives $AE=ac$ and $BE=bc$. The segments $AE$ and $BE$ cut the trapezoid into $ADE$, $BCE$ and $ABE$, which have side lengths scaled from those of the tile by $a$, $b$ and $c$, respectively. A parallel grid subdivides a triangle scaled by a positive integer $m$ into $m^2$ congruent copies of the original tile. For $(a,b,c)=(3,5,7)$, this gives $9+25+49=83$ tiles, with short base $34$, legs $15$ and long base $49$. Since $c^2-a-b=41$, the short base fails the threshold under either convention. The long base $49$ also leaves a remainder of four when divided by $15$.

## Source or original work

    Yan X Zhang, Tiling Triangles with a 120-Degree Angle, arXiv:2512.22696v4, 4 April 2026. Version 4, printed and PDF p. 13, Conjecture 5, read with the long-base definition in Section 2.2 on p. 3.

## Definitions and assumptions

    The tile is a nondegenerate Euclidean triangle with positive pairwise coprime integer side lengths $a,b,c$. The angle opposite $c$ is $120^\circ$, encoded by the cosine-law identity $c^2=a^2+ab+b^2$.
    
    An ideal trapezoid is a nondegenerate isosceles trapezoid with both angles at its long base equal to $60^\circ$. Place the long base on the horizontal axis by a rigid motion, reflecting if needed so that the short base is above it. Each leg of length $\ell$ has inward horizontal projection $\ell/2$ and height $\ell\sqrt{3}/2$. The closed trapezoid is the convex hull of the consecutive vertices
    $$(0,0),\quad (x+\ell,0),\quad (x+\ell/2,\ell\sqrt{3}/2),\quad (\ell/2,\ell\sqrt{3}/2).$$
    Each tile is a nondegenerate closed triangle with side-length multiset $\{a,b,c\}$. Reflections are allowed. Distinct tiles have disjoint interiors, and the union of the closed tiles equals the entire closed trapezoid.

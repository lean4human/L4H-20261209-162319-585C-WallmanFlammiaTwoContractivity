# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Wallman–Flammia two-contractivity conjecture for finite exact unitary 2-designs

## Original statement

    Let $d\ge 2$ and let $\Lambda$ be a completely positive trace-preserving map on $M_d(\mathbb{C})$ that is nonunitary. Let $G\le U(d)$ be a finite exact unitary 2-design subgroup. Write $\operatorname{Ad}_U(X)=UXU^\dagger$ and set
    $$
    T_G(\Lambda)=\frac{1}{|G|}\sum_{U\in G}(\operatorname{Ad}_U\circ\Lambda\circ\operatorname{Ad}_{U^\dagger})^{\otimes 2}.
    $$
    Does $T_G(\Lambda)$ have at most one eigenvalue of modulus one, counted with algebraic multiplicity, for every such $d$, $\Lambda$ and $G$?

## Source or original work

    Joel J. Wallman and Steven T. Flammia, Randomized Benchmarking with Confidence, arXiv:1404.6025v4 (2015). Section VII, PDF p. 24, unnumbered conjecture immediately before Proposition 16. Definition 15 is on p. 23. Section II, pp. 2–3, specifies the finite exact unitary 2-design, and Section V.A, p. 8, defines the group twirl.

## Definitions and assumptions

    Nonunitary means there is no $V\in U(d)$ with $\Lambda(X)=VXV^\dagger$ for every $X\in M_d(\mathbb{C})$. The uniform average of $(\overline U)^{\otimes 2}\otimes U^{\otimes 2}$ over $G$ equals its Haar probability average over $U(d)$. The twirl acts on the full complex tensor square $M_d(\mathbb{C})^{\otimes 2}$, with the same $U$ in both factors of each summand.

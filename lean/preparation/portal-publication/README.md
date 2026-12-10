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

## Source attribution

Authors: Joel J. Wallman, Steven T. Flammia

Location: Section VII, PDF p. 24, unnumbered conjecture immediately before Proposition 16. Definition 15 is on p. 23. Section II, pp. 2–3, specifies the finite exact unitary 2-design, and Section V.A, p. 8, defines the group twirl.

Wallman and Flammia prove the unital case in Proposition 16 and state the qubit corollary in the preceding paragraph. The fixed TrureTuring declaration proves the finite exact-design conjecture in all dimensions d ≥ 2, including nonunital channels.

Previous manuscript commit: `f78c09933fff0658b0a22e8be5ec1101983e01c6`

## 中文题面

设 $d\ge 2$，$\Lambda$ 是复矩阵代数 $M_d(\mathbb{C})$ 上的非酉、完全正且保迹的映射。设 $G\le U(d)$ 是一个有限精确酉 2-设计子群。记 $\operatorname{Ad}_U(X)=UXU^\dagger$，并定义
$$
T_G(\Lambda)=\frac{1}{|G|}\sum_{U\in G}(\operatorname{Ad}_U\circ\Lambda\circ\operatorname{Ad}_{U^\dagger})^{\otimes 2}.
$$
对每一组这样的 $d$、$\Lambda$ 和 $G$，$T_G(\Lambda)$ 按代数重数计是否至多有一个模为 1 的特征值？

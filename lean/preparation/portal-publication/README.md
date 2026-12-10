# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Maity–Furuichi–Dutta comparison of Tsallis bounds for noncommuting positive definite states (Case 5)

## Original statement

    In each finite dimension $n$, let $\rho,\sigma\in M_n(\mathbb C)$ be positive definite matrices with $\operatorname{Tr}\rho=\operatorname{Tr}\sigma=1$ and $\rho\sigma\ne\sigma\rho$. Take real parameters $\alpha,r,z,q$ with $0\le\alpha<1$, $r\ne 0$, $z>0$ and $q>1-\alpha$. The two expressions compared in the paper for the Tsallis relative entropy $D_\alpha(\rho\Vert\sigma)=\operatorname{Tr}(\rho-\rho^\alpha\sigma^{1-\alpha})/(1-\alpha)$ are defined below, with $\ln_s(x)$ used for $s\ne 0$ and $x>0$.
    
    $$
    \ln_s(x)=\frac{x^s-1}{s},
    \qquad
    B_1(\rho\Vert\sigma)=
    \frac{1}{\alpha-1}\ln_r\!\left(
    \operatorname{Tr}\!\left[
    \left(\sigma^{(1-\alpha)/(2z)}\rho^{\alpha/z}\sigma^{(1-\alpha)/(2z)}\right)^z
    \right]\right),
    $$
    $$
    B_2(\rho\Vert\sigma)=
    -\operatorname{Tr}\!\left[
    \rho\,\ln_{1-\alpha}\!\left(
    \left(\rho^{-q/2}\sigma^q\rho^{-q/2}\right)^{1/q}
    \right)\right].
    $$
    
    Does the following inequality hold for every such pair and all such parameters?
    
    $$
    B_1(\rho\Vert\sigma)\le B_2(\rho\Vert\sigma).
    $$

## Source or original work

    Srikrishna Maity, Shigeru Furuichi and Supriyo Dutta, r-deformed α-z-Rényi relative entropy, arXiv:2607.01805v1 (2 July 2026). §4, Case 5, p. 12, opening numerical observation for two density operators. The noncommutation hypothesis and the inequalities 0 ≤ α < 1 and q > 1 − α appear in the Introduction, p. 2, Eqs. (8)–(9). The target is the second inequality in Eq. (9). Figure 2 on p. 13 illustrates the comparison.

## Definitions and assumptions

    Real powers and $\ln_s$ on positive definite matrices use spectral functional calculus. Positive definiteness makes $\rho^{-q/2}$ well-defined and ensures the support inclusion in Definition 2. All trace expressions in the statement are real. Lean takes the real part of each complex trace used in the comparison.

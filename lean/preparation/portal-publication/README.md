# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Gibilisco–Isola Conjecture 8.1 on Wigner–Yanase–Dyson scalar curvature

## Original statement

    Does there exist $\varepsilon>0$ such that for every real $p$ with $1<p<1+\varepsilon$ and every positive integer $n$, the scalar curvature of the Wigner–Yanase–Dyson metric $\operatorname{WYD}(p)$ on $\mathcal{D}_n^1$ is Schur-increasing? In the authors' convention, if $\rho,\sigma\in\mathcal{D}_n^1$ and $\rho$ is more mixed than $\sigma$, then
    $$
    \operatorname{Scal}_{p,n}(\rho)\geq\operatorname{Scal}_{p,n}(\sigma).
    $$

## Source or original work

    Paolo Gibilisco and Tommaso Isola, On the monotonicity of scalar curvature in classical and quantum information geometry, arXiv:math-ph/0407007v2 (8 October 2004). §8, Conjecture 8.1, printed and PDF p. 14.

## Definitions and assumptions

    The space $\mathcal{D}_n^1$ consists of positive-definite complex Hermitian $n\times n$ matrices of trace one. Order the eigenvalues $\lambda_1(\rho)\geq\cdots\geq\lambda_n(\rho)$ with multiplicities. The relation “$\rho$ is more mixed than $\sigma$” means that $\sum_{i=1}^k\lambda_i(\rho)\leq\sum_{i=1}^k\lambda_i(\sigma)$ for every $1\leq k<n$. The full sums equal one.
    
    For $p>1$, set $a=1/p$ and $b=1-a$. The metric $\operatorname{WYD}(p)$ is associated to the normalized operator-monotone function
    $$
    f_p(t)=ab\,\frac{(t-1)^2}{(t^a-1)(t^b-1)}\quad(t>0,\ t\ne 1),\qquad f_p(1)=1.
    $$
    Its kernel is $c_p(x,y)=1/(y f_p(x/y))$ for $x,y>0$. The metric is $g_{p,\rho}(A,B)=\operatorname{Tr}\bigl(A\,c_p(L_\rho,R_\rho)(B)\bigr)$ on traceless Hermitian tangent vectors, where $L_\rho$ and $R_\rho$ are left and right multiplication by $\rho$.

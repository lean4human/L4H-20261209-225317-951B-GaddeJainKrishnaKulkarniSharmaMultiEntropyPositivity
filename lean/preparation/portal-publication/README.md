# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Positivity of the multi-entropy replica invariant

## Original statement

    Let $n,q\ge 2$ be integers. For each party $a=1,\ldots,q$, let $L_a$ be a finite orthonormal basis index set. Write $X=\prod_{a=1}^q L_a$ and take any complex pure-state amplitude $\psi:X\to\mathbb C$ with $\sum_{u\in X}|\psi(u)|^2=1$. On the replica set $R=(\mathbb Z/n\mathbb Z)^{q-1}$, let $\tau_a$ add $1$ in coordinate $a$ for $a<q$, and let $\tau_q$ be the identity. Define the replica contraction using the permutations prescribed after Eq. (1.10).
    
    $$
    E_n^{(q)}(\psi)=\sum_{x:R\to X}\prod_{r\in R}
      \overline{\psi(x(r))}\,
      \psi\bigl((x(\tau_a(r))_a)_{a=1}^{q}\bigr).
    $$
    
    Is $E_n^{(q)}(\psi)$ a strictly positive real number for every such choice?

## Source or original work

    Abhijit Gadde, Shraiyance Jain, Vineeth Krishna, Harshal Kulkarni, and Trakshu Sharma, Monotonicity conjecture for multi-party entanglement I, arXiv:2308.16247v1 (2023). Published as Monotonicity conjecture for multi-party entanglement. Part I, JHEP 02 (2024) 025, DOI 10.1007/JHEP02(2024)025. §7, printed p. 35 (PDF p. 36), paragraph beginning “The definition (1.11) … requires that the quantity … be positive definite,” specifically the request to prove positivity in general. §1.2, printed pp. 6–7 (PDF pp. 7–8), Eq. (1.9) for the normalized state, Eq. (1.10) and the subsequent choice of permutations for the replica invariant, and Eq. (1.11) with footnote 2 for the real logarithm.

## Definitions and assumptions

    The local dimensions are arbitrary and finite. Positivity means $\operatorname{Re} E_n^{(q)}(\psi)>0$ and $\operatorname{Im} E_n^{(q)}(\psi)=0$. The replica order $n=1$ has one replica and gives $E_1^{(q)}(\psi)=1$ by normalization.

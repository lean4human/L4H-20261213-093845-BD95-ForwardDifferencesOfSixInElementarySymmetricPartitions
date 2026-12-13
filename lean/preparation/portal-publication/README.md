# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Forward differences of the multiplicity of six in elementary symmetric partitions

## Original statement

    Prove or disprove that for all integers $n\ge 0$ and $k\ge 2$,
    
    $$
    \Delta^{k-1}m_6\bigl(\operatorname{ImP}_k(n)\bigr) = m_6\bigl(\mathcal P(n)\bigr) + m_2\bigl(\mathcal P(n-2)\bigr) - m_3\bigl(\mathcal P(n-2)\bigr).
    $$

## Source or original work

    Cristina Ballantine, George Beck, Mircea Merca, and Bruce E. Sagan. Elementary symmetric partitions. arXiv preprint, version three, October 2024. Section Five, Conjecture Eighteen, second displayed equality.

## Definitions and assumptions

    Let $\mathcal P(t)$ be the set of partitions of the integer $t$ into positive parts. Its elements are weakly decreasing sequences with sum $t$. For $t<0$ the set is empty, and for $t=0$ it consists of the empty partition.
    
    For $\lambda=(\lambda_1,\ldots,\lambda_\ell)\in\mathcal P(t)$ with $\ell\ge k$, let $\operatorname{pre}_k(\lambda)$ be the partition whose parts are the products $\lambda_{j_1}\cdots\lambda_{j_k}$ over all $1\le j_1<\cdots<j_k\le\ell$. Each choice of positions contributes one part, so equal products can occur repeatedly. Let $\operatorname{ImP}_k(t)$ be the set of all distinct partitions obtained this way.
    
    For a partition $\mu$ and $i\in\{2,3,6\}$, let $m_i(\mu)$ be the number of its parts equal to $i$. For a finite set $S$ of partitions, define $m_i(S)=\sum_{\mu\in S}m_i(\mu)$.
    
    The forward difference is $(\Delta f)(t)=f(t+1)-f(t)$. Its iterate $\Delta^{k-1}$ acts on the weight variable with $k$ fixed.

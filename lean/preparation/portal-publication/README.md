# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    O’Connor–Ramgoolam conjecture on the two leading high-temperature classes in tensor quantum mechanics

## Original statement

    Set $I_N=[1^N]$ and $T_N=[2,1^{N-2}]$, the cycle types of the identity and a transposition. Prove that for every $N\ge 2$ and $s\ge 1$,
    
    $$
    D_s(I_N)=N^s,\qquad
    D_s(T_N)=\frac{N^s+(N-2)^s}{2}<D_s(I_N).
    $$
    
    Prove also that every partition $p$ of $N$ with $p\ne I_N$ and $p\ne T_N$ satisfies $D_s(p)<D_s(T_N)$.

## Source or original work

    Denjoe O’Connor and Sanjaye Ramgoolam, Gauged permutation invariant tensor quantum mechanics, least common multiples and the inclusion-exclusion principle, arXiv:2506.18813v2 (5 August 2025). §9, first paragraph, p. 32, asks for a proof of the leading-two-classes conjecture for general tensor rank. §7.2, pp. 25–27, states the ordering, defines the degree in (7.19), and gives the two class contributions in (7.21) and (7.30).

## Definitions and assumptions

    Let $N\ge 2$ and $s\ge 1$ be integers. For a partition $p$ of $N$ into positive integers, let $A(p)$ be its set of distinct part sizes and $m_a$ the multiplicity of size $a$. Define the rational degree by
    
    $$
    D_s(p)=\sum_{(a_1,\ldots,a_s)\in A(p)^s}
    \frac{\prod_{j=1}^{s} a_j m_{a_j}}{\operatorname{lcm}(a_1,\ldots,a_s)}.
    $$
    
    The sum runs over ordered tuples whose entries may repeat. The least common multiple is taken in the positive integers.

## Source attribution

Authors: Denjoe O’Connor, Sanjaye Ramgoolam

Location: arXiv:2506.18813v2, §9, first paragraph, p. 32, asks for a proof of the leading-two-classes conjecture for general tensor rank. §7.2, pp. 25–27, states the ordering, defines the degree in (7.19), and gives the two class contributions in (7.21) and (7.30).

Denjoe O’Connor and Sanjaye Ramgoolam give the two class contributions in §7.2 and credit Appendix B of their matrix-model paper (reference [3], arXiv:2405.13150) with the proof at rank s = 2. They ask for the general-rank proof in §9.

Previous manuscript commit: `211af3ac019d77effd5c47d9661ab280f836a2cc`

## 中文题面

令 $I_N=[1^N]$ 和 $T_N=[2,1^{N-2}]$ 分别为恒等置换和换位的循环类型。证明对每个 $N\ge 2$ 和 $s\ge 1$，

$$
D_s(I_N)=N^s,\qquad
D_s(T_N)=\frac{N^s+(N-2)^s}{2}<D_s(I_N).
$$

再证明对 $N$ 的每个满足 $p\ne I_N$ 且 $p\ne T_N$ 的分拆 $p$，都有 $D_s(p)<D_s(T_N)$。

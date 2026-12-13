# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s modulo four conjecture for the positive-index terms of OEIS A380056

## Original statement

    Let $a_n$ be the integer sequence OEIS A380056 with exponential generating function
    $$A(x)=\sum_{n\ge 1}a_n\frac{x^n}{n!}=\frac{e^x-1}{\cos(2x)}.$$
    Paul D. Hanna conjectured that
    $$a_n\equiv 1\pmod{4}\qquad(n\ge 1).$$

## Source or original work

    Paul D. Hanna, The On-Line Encyclopedia of Integer Sequences, A380056 (2025), COMMENTS, first conjecture, and FORMULA (1).

## Definitions and assumptions

    Extend the sequence by $a_0=0$. The Hurwitz coefficients $C_k$ are defined by
    $$\cos(2x)=\sum_{k\ge 0}C_k\frac{x^k}{k!},\qquad C_{2j}=(-4)^j,\qquad C_{2j+1}=0\quad(j\ge 0).$$
    Comparing Hurwitz coefficients in $A(x)\cos(2x)=e^x-1$ gives
    $$\sum_{j=0}^{\lfloor n/2\rfloor}\binom{n}{2j}(-4)^j a_{n-2j}=1\qquad(n\ge 1).$$
    The term with $j=0$ is $a_n$, so this recurrence and $a_0=0$ determine the sequence. The Lean target uses these coefficient equations.

## Source attribution

Authors: Paul D. Hanna

Location: OEIS A380056, COMMENTS, first conjecture. “Conjecture: a(n) == 1 (mod 4) for n >= 1.” FORMULA (1) gives the exponential generating function. AUTHOR dates the entry to 28 January 2025.

Paul D. Hanna posed the conjecture in OEIS A380056. Lien-Hung Su proves it at every positive index in Section 8, p. 6 of Shifted Gauss Congruences and Euler–Witt Integrality (Zenodo v1, 2026).

Previous manuscript commit: `e04eba99cd61f1cca1ed55f0ae38fc9f9f711d41`

## 中文题名

Hanna 关于 OEIS A380056 正下标项的模 4 同余猜想

## 中文题面

设 $a_n$ 为 OEIS A380056 的整数数列，其指数生成函数为
$$A(x)=\sum_{n\ge 1}a_n\frac{x^n}{n!}=\frac{e^x-1}{\cos(2x)}.$$
Paul D. Hanna 提出如下猜想。
$$a_n\equiv 1\pmod{4}\qquad(n\ge 1).$$

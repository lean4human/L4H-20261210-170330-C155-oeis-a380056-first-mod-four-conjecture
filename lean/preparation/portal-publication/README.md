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

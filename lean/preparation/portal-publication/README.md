# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s congruence modulo 3 for OEIS A396803

## Original statement

    Let $A(x)\in\mathbb{Q}[[x]]$ be the formal power series with $A(0)=0$ satisfying
    $$
    A(x)=x\exp\bigl(A^{\circ 3}(x)\bigr),\qquad A^{\circ 3}(x)=A(A(A(x))).
    $$
    For each positive integer $n$, write $a(n)=n!\,[x^n]A(x)$. Prove that every $a(n)$ is a natural number and
    $$
    a(n)\equiv n\pmod{3}\qquad(n\ge 1).
    $$
    The residues therefore repeat $1,2,0$ from $n=1$.

## Source or original work

    Paul D. Hanna, The On-Line Encyclopedia of Integer Sequences, A396803 (entry dated 8 June 2026). COMMENTS (%C), second conjecture. The opening FORMULA (%F) line and formula (1.b) give the factorial convention and the defining equation.

## Definitions and assumptions

    Here $[x^n]$ extracts the ordinary coefficient of $x^n$. The factor $n!$ gives the exponential generating function coefficient. For a series $B$ with $B(0)=0$, use the formal exponential $\exp(B)=\sum_{j\ge 0}B^j/j!$.

# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Yanev’s Gray-code closed form for OEIS A163617

## Original statement

    Let $a$ be the sequence defined for nonnegative integers $m$ by
    
    $$
    a(0)=0,\qquad
    a(2m)=2a(m),\qquad
    a(2m+1)=2a(m)+2+(-1)^m
    $$
    
    Confirm Yanev’s conjecture that for every integer $n\ge 0$,
    
    $$
    a(n)=\left(n\mathbin{\operatorname{XOR}}\left\lfloor\frac{n}{2}\right\rfloor\right)
    +\frac{6n+1-(-1)^n}{4}.
    $$
    
    The exclusive-OR term is the binary reflected Gray-code value at $n$, recorded as OEIS A003188.

## Source or original work

    Velin Yanev, OEIS A163617, FORMULA, conjecture dated December 17, 2016.

## Definitions and assumptions

    The indices start at zero. $\operatorname{XOR}$ acts on the binary expansions of nonnegative integers. The correction term is evaluated in the integers. Its numerator is divisible by four for every $n\ge 0$.

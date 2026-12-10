# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    OEIS A400429 conjecture on the second semi-meander diagonal

## Original statement

    Place $2n$ vertices $0,1,\ldots,2n-1$ on a line in order. The lower arches form the fixed rainbow pairing $i\leftrightarrow 2n-1-i$. Choose a noncrossing perfect matching of the vertices by upper arches whose union with the lower arches forms a single loop. Its winding number is the number of upper arches with one endpoint in $0,\ldots,n-1$ and the other in $n,\ldots,2n-1$.
    
    For $1\le k\le\lfloor n/2\rfloor$, let $T(n,k)$ count these matchings with winding number $2(k-1)+(n\bmod 2)$. The second diagonal $D_2(n)=T(n,\lfloor n/2\rfloor-1)$ thus counts exactly the matchings of winding number $n-4$.
    
    Prove that for every integer $n\ge 4$,
    $$
    D_2(n)=\frac{n^2+2n+(n\bmod 2)-20}{2}.
    $$

## Source or original work

    Hunter Hogan, The On-Line Encyclopedia of Integer Sequences, A400429 (2026), revision 16, FORMULA for the second diagonal.

## Definitions and assumptions

    $n\in\mathbb{N}$ and $n\ge 4$. Count matchings on the fixed ordered vertices with the given lower rainbow.

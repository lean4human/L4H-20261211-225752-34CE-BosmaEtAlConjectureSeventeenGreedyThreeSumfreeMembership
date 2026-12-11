# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bosma et al.’s Conjecture 17 on two-parameter greedy three-sumfree membership

## Original statement

    For integers $d\ge 2$ and $g\ge d+1$, let $S_{1,g,g+d}=(a_n)_{n\ge 1}$ be the increasing sequence of positive integers with first three terms $1,g,g+d$. For each $n>3$, let $a_n$ be the least integer greater than $a_{n-1}$ that is not a sum of three distinct earlier terms.
    
    Prove that for every positive integer $z$,
    
    $$
    \begin{aligned}
    z\in S_{1,g,g+d}\quad\Longleftrightarrow\quad
    &z\in\{1,g,2g+d-1,2g+d\}\\
    &\text{or}\quad
    \bigl(z\ge g+d\ \land\
    z\bmod(5g+2d)\in\{g+d-2,g+d-1,\ldots,2g+d-2\}\bigr).
    \end{aligned}
    $$
    
    In particular, after the first $g+3$ terms, the residues of the sequence modulo $5g+2d$ repeat with period $g+1$.

## Source or original work

    Wieb Bosma, René Bruin, Robbert Fokkink, Jonathan Grube, Anniek Reuijl, and Thian Tromp. Using Walnut to Solve Problems from the OEIS. Journal of Integer Sequences, volume 28, 2025, article 25.3.8. Section Five, Conjecture Seventeen on printed page eighteen. The greedy rule is on printed page sixteen and the seed notation is on printed page seventeen.

## Definitions and assumptions

    The three summands have indices $1\le i<j<k<n$. Residues are least nonnegative residues, and the displayed residue interval includes both endpoints.

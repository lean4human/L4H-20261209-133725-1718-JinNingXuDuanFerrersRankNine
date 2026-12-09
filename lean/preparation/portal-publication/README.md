# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Optimal rank-distance-nine codes for [[2,3,4,4]]₃ (Jin–Ning–Xu–Duan, Problem 1 example)

## Original statement

    Let \(F\) be a finite field of odd order \(q>3\). Let \(\mathcal D=[[2,3,4,4]]_3\) be the \(12\times12\) Ferrers diagram with top-aligned column heights \((6,6,6,9,9,9,12,12,12,12,12,12)\). Does there exist, for every such \(F\), an \(F\)-linear subspace \(C\) of \(12\times12\) matrices supported on \(\mathcal D\), of dimension \(27\) and minimum rank distance exactly \(9\)?

## Source or original work

    Yong Jin, Yuhao Ning, Dengming Xu and Chengming Duan, New constructions of optimal Ferrers diagram rank-metric codes for quasi-block monotone Ferrers diagrams, arXiv:2611.19070v1 (2026). §4, Problem 1, final sentence (printed and PDF p. 18). Example 3.5 (p. 11) displays the diagram and gives the dimension for distance nine over the binary field.

## Definitions and assumptions

    A supported matrix has zero entries below the prescribed height in each column. For a linear code, minimum rank distance \(9\) means that every nonzero codeword has rank at least \(9\) and some nonzero codeword has rank \(9\). The Etzion–Silberstein bound at distance \(9\) is \(\nu_{\min}(\mathcal D,9)=27\). The Lean target also states that every supported \(F\)-linear subspace whose nonzero matrices have rank at least \(9\) has dimension at most \(27\).

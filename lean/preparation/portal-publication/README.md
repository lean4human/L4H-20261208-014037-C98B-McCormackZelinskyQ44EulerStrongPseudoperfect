# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    McCormack–Zelinsky Question 44 on strong pseudoperfection among Euler forms

## Original statement

    Let $E$ be the set of positive integers $q^s m^2$ with $q$ prime, $s,m$ positive integers, $q\equiv s\equiv 1\pmod 4$ and $\gcd(q,m)=1$. Let $E_{\mathrm{SP}}$ be the subset of strongly pseudoperfect elements of $E$. For a set $A$ of positive integers, write $A(x)=\#\{n\in A:n\le x\}$.
    
    Is being strongly pseudoperfect a strong restriction, a weak restriction, or neither in $E$? Put $R(x)=E_{\mathrm{SP}}(x)/E(x)$. The restriction is strong if $R(x)$ tends to $0$ as $x\to\infty$, weak if it tends to $1$, and neither if it tends to neither endpoint, including when the limit does not exist. The Lean target tests the strong answer by requiring convergence to $0$ and excluding the other two cases.

## Source or original work

    Tim McCormack and Joshua Zelinsky, Weighted Versions of the Arithmetic-Mean-Geometric Mean Inequality and Zaremba’s Function, arXiv:2312.11661v4 (2026), DOI 10.48550/arXiv.2312.11661, §4, pp. 18–19, Question 44. The same question was posed as Question 45 in arXiv:2312.11661v1 (2023).

## Definitions and assumptions

    Following the wording on pp. 5 and 15, a strongly pseudoperfect positive integer $n$ is pseudoperfect (some subset $S_0$ of its positive proper divisors sums to $n$) and has a subset $S_1$ of its positive divisors summing to $2n$ with $d\in S_1$ if and only if $n/d\in S_1$ for every positive divisor $d$ of $n$. As specified on p. 18, membership of $n$ in $S_1$ is optional.
    
    The Euler-form definition permits both parities of $m$ and every positive $s\equiv1\pmod4$. Counts are of distinct integers. The denominator is positive from $x=5$ onward. For $x\ge 5$ the ratio agrees with the value at $\lfloor x\rfloor$, so Lean uses natural thresholds.

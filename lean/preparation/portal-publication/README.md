# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Whether initial-segment least common multiples are divisor-sum champions for every summand limit

## Original statement

    Is $M_m$ an $r$-champion for every pair of positive integers $m,r$?

## Source or original work

    Paul Erdős, Some of my Favourite Problems in Number Theory, Combinatorics, and Geometry, Resenhas 2(2), 165–186, 1995. Printed page 172, item 13, the question about least common multiples as divisor-sum champions.

## Definitions and assumptions

    For positive integers $r$ and $n$, let $g_r(n)$ be the least positive integer that cannot be written as a sum of at most $r$ distinct positive divisors of $n$. Call $n$ an $r$-champion when $g_r(n)>g_r(t)$ for every positive integer $t<n$. For each positive integer $m$, let $M_m=\operatorname{lcm}(1,2,\ldots,m)$.

## Source attribution

Authors: Paul Erdős

Location: Printed page 172, item 13, the question about least common multiples as divisor-sum champions

Erdős records the case of one summand and gives 18 as a two-summand champion outside the least-common-multiple sequence.

Previous manuscript commit: `a76f9c91de09f909362344ac9aa5cf309946b767`

## 中文题名

初始整数段的最小公倍数是否对每个项数限制都是冠军

## 中文题面

对每对正整数 $m,r$，$M_m$ 都是 $r$-冠军吗？

## 中文假设

对正整数 $r,n$，令 $g_r(n)$ 为不能表示成 $n$ 的至多 $r$ 个互异正因子之和的最小正整数。若每个正整数 $t<n$ 都满足 $g_r(n)>g_r(t)$，就称 $n$ 为 $r$-冠军。对正整数 $m$，令 $M_m=\operatorname{lcm}(1,2,\ldots,m)$。

## 中文来源说明

Paul Erdős, Some of my Favourite Problems in Number Theory, Combinatorics, and Geometry, Resenhas 2(2), 165–186, 1995。印刷页 172，第 13 项，初始整数段最小公倍数是否都是限项冠军。

## Mathematical value

Tests the record condition for the first missing sum at every positive summand limit.

## 中文价值说明

核验每个正项数限制下首个缺失和是否满足纪录条件。

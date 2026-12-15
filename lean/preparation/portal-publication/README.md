# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Motzkin enumeration for the stack avoiding 1-32 and 3-21

## Original statement

    Let $\sigma_1=1\underline{32}$ and $\sigma_2=3\underline{21}$. Let $\mathrm{SC}_{\sigma_1,\sigma_2}$ be the right-greedy stack-sorting map whose stack simultaneously avoids $\sigma_1$ and $\sigma_2$. For each positive integer $n$, write $\mathrm{Sort}_n(\mathrm{SC}_{\sigma_1,\sigma_2})$ for the permutations in $\mathfrak{S}_n$ whose output under this map avoids the classical pattern $231$, or equivalently, that are sorted to the identity by the composite $s\circ\mathrm{SC}_{\sigma_1,\sigma_2}$, where $s$ is West's stack-sorting map.
    
    Zhao conjectures that for every $n\ge 1$,
    $$
    \bigl|\mathrm{Sort}_n(\mathrm{SC}_{1\underline{32},\,3\underline{21}})\bigr| = M_n,
    $$
    where $M_n$ is the $n$th Motzkin number (OEIS A001006).

## Source or original work

    William Zhao, Stack-Sorting with Stacks Avoiding Vincular Patterns, arXiv:2410.17057v1 (2024), Section 5, Table 4, page 21.

## Definitions and assumptions

    Read the input from left to right and the stack from top to bottom. An underlined pair in a vincular pattern must occupy adjacent positions in the stack. Push the next input entry whenever the resulting stack avoids both patterns. If the push is blocked, pop the top entry to the output and retry the same input entry. After the input is exhausted, pop the remaining entries to the output.
    
    The Motzkin numbers are indexed by $M_0=1$, $M_1=1$, $M_2=2$, $M_3=4$. One formula for the indexing used here is
    $$
    M_n=\sum_{k=0}^{\lfloor n/2\rfloor}\binom{n}{2k}\frac{\binom{2k}{k}}{k+1}.
    $$

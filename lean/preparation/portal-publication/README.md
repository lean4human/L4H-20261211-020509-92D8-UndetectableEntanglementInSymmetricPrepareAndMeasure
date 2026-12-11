# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Are some entangled states undetectable by symmetric prepare-and-measure protocols with product measurements?

## Original statement

    In the symmetric entanglement-assisted prepare-and-measure scenario, is there a finite-dimensional entangled bipartite state $\rho_{AB}$ with the following property? For every positive message dimension $d$, every choice of finite nonempty input alphabets $X,Y,Z$ and output alphabet $C$, every pair of local encoding families, and every product measurement protocol allowed below, a strategy with no shared entanglement reproduces the full conditional distribution $p(c\mid x,y,z)$ using two $d$-dimensional messages.
    
    The shared state is chosen once. A different simulation may be used for each protocol, but within a simulation the same shared-randomness law must work for all $(x,y,z)$ and the probabilities must agree for every $(x,y,z,c)$. Such a state would give a fundamental limitation analogous to Proposition 1 in the standard prepare-and-measure scenario. The question concerns the existence of that limitation.

## Source or original work

    Pharnam Bakhshinezhad, Mohammad Mehboudi, Carles Roch i Carceller and Armin Tavakoli, Scalable entanglement certification via quantum communication, PRX Quantum 5, 020319 (2024), arXiv:2401.00796v2, DOI 10.1103/PRXQuantum.5.020319. Section VII, page 8, the caption of Table I and the discussion of operational nonclassicality.

## Definitions and assumptions

    **State and encoding.** The local source dimensions are arbitrary positive finite integers. The density matrix $\rho_{AB}$ is entangled when it cannot be expressed as a finite convex combination of product density matrices on the two source systems. Alice and Bob receive $x\in X$ and $y\in Y$ and apply local completely positive trace-preserving channels $\Lambda_x$ and $\Gamma_y$. Each sends a system of dimension $d$ to Charlie.
    
    **Charlie's measurements.** For each $z\in Z$, Charlie uses local POVMs on the two messages and applies a stochastic rule to the two outcomes to produce $c\in C$. The POVMs may be independent or one-way adaptive in either order. If the first message is measured first, the effective effects have the form
    $$
     M_{c\mid z}=\sum_{i,j}t_z(c\mid i,j)\,A_{i\mid z}\otimes B_{j\mid z,i}.
    $$
    Here $\{A_{i\mid z}\}_i$ is a POVM, $\{B_{j\mid z,i}\}_j$ is a POVM for each $i$, and $t_z(\cdot\mid i,j)$ is a probability distribution. Measuring the second message first gives the other order with the tensor factors still ordered by message. In the independent case the second POVM is independent of the first outcome. The induced probabilities are
    $$
     p(c\mid x,y,z)=\operatorname{tr}\!\left((\Lambda_x\otimes\Gamma_y)(\rho_{AB})M_{c\mid z}\right).
    $$
    
    **Simulation.** Alice, Bob and Charlie may share an input-independent classical variable $\lambda$ with probabilities $q_\lambda$. Conditional on it, Alice and Bob send arbitrary $d$-dimensional density matrices $\alpha_{x,\lambda}$ and $\beta_{y,\lambda}$. Charlie may use any joint POVM $\{N_{c\mid z,\lambda}\}_{c\in C}$ on both messages. The simulated probabilities are
    $$
     p_{\mathrm{sim}}(c\mid x,y,z)
     =\sum_\lambda q_\lambda\,\operatorname{tr}\!\left((\alpha_{x,\lambda}\otimes\beta_{y,\lambda})N_{c\mid z,\lambda}\right).
    $$
    Finite mixtures suffice for these finite alphabets, since the set of correlations with a fixed shared random value is compact in a finite-dimensional real vector space. Input-independent mixtures of assisted protocols with the fixed state are covered by mixing their respective simulations.

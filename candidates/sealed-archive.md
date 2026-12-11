# The sealed archive

**Status, 11 December 2026.** The finite result is proved in Lean. The prospective argument is a candidate contribution to the philosophy of inquiry. Its priority and the constituency for its strongest premise remain open.

## What would you put on the application?

Two ancient towns each used either a sun or a moon as an official seal. Both historical questions are open and equally worth settling. An archive will let you authenticate one surviving impression. A fair draw determines which town's impression you receive. It arrives labelled and perfectly legible. Your prior gives equal weight to the four possible histories, and the draw is independent of the history. The other impression will remain inaccessible.

A funder asks for **one informative question about the towns whose answer this project is more likely than not to settle completely**. You can write whatever question you like. You can combine facts about the towns or ask a many-valued question. Can you honestly complete the form? If you could choose which impression to see, the answer would be yes. The archive makes the choice.

Every opening produces a complete answer to a previously open question about an ancient town. Yet no answer to the funder's request exists if the correct answer to the proposed question is uniquely fixed by the historical facts. This remains true even if the funder gives you the four histories and lets you design any partition of them.

## Three claims to put under pressure

1. **Guaranteed discovery.** A costless, reliable procedure that always conclusively settles one of these equally valuable historical questions qualifies as rational historical inquiry in the case described.
2. **A prospective target.** Every qualifying inquiry of this kind has at least one informative question about the historical subject, fixed before the evidence arrives, that it is more likely than not to settle completely. Its correct answer is a function of the history.
3. **The archive is possible.** The evidential possibilities and chances are as described. To settle a question completely, the observation must exclude every alternative correct answer.

Claims 1 and 3 admit the project. Claim 2 supplies a question that the following counting argument rules out. The substantive challenge is to motivate claim 2. Saying that inquiry aims at knowledge, or that a question guided a discovery, is insufficient to establish it.

## The counting argument

Write the four histories in a square. A proposed question can attach **any** answer label to each cell.

| North / South | Sun | Moon |
| --- | --- | --- |
| Sun | a | b |
| Moon | c | d |

The four equally probable observations select the top row, bottom row, left column, or right column. A row or column resolves the proposed question exactly when its two labels agree. If **three** of these four pairs agree, their edges connect all four cells. All labels would then be identical, and the question would already have been settled before opening the archive. An informative question can therefore be settled on at most two observations out of four. Asking about the northern seal attains the bound.

The quantifiers matter. After every opening one can identify a question that was answered. Before opening one can even specify the whole menu. Neither fact supplies a single fixed historical question with a better-than-even prospect. No assumption about self-reference, omniscience, or S5 enters.

[Lean proof](../formal/Archive.lean). `resolvesNorth` and `resolvesSouth` identify the four tests, `everyOpeningAnswersSomething` gives the retrospective witness, and `halfBound` and `boundAttained` establish sharpness. Lean counts the resolving observations. Their equal probabilities come from the explicit prior and sampling design.

## A hundred towns and a limit on the argument

Here are two further **hand proofs**. They identify what can and cannot be strengthened.

**One per cent.** Take n ≥ 2 independent fair seals and draw one of the n towns uniformly. Consider any yes-or-no question about the history with prior odds of 50:50. Its yes and no sets each contain half the histories. A single labelled impression also leaves exactly half possible. If it settles the question, its half must *equal* the yes set or the no set. The question is therefore equivalent to asking about that very town, up to swapping yes and no. Other towns reveal nothing decisive about it. Every fixed balanced question thus has resolution probability either zero or 1/n. With a hundred towns, every opening settles an initially 50:50 question, while even the best initially 50:50 question chosen in advance has only a one per cent chance. Naming the town in advance attains the bound.

**Why the 50:50 qualifier matters.** In the same n-town archive, ask whether *all* seals were suns. A moon settles this negatively. Its resolution chance is one half, even for a hundred towns. More generally, for n ≥ 2 no nonconstant, single-answer target can exceed one half here. If both possible observations at one town settle it with distinct answers, it depends only on that town and resolves with chance 1/n. If they settle it with the same answer it was constant. Otherwise at most one of each town's two observations settles it, giving at most n out of 2n.

There is a reason the unrestricted 1/2 ceiling is worth keeping. Consider **any** finite experiment on equally probable histories where every observation rules out at least half of them. Average, over histories h, the chance that the experiment rules out h. The average is at least one half, so some h is ruled out with chance at least one half. The fixed question “Was the history h?” is conclusively answered whenever h is ruled out. Thus no such design can push the best fixed, unrestricted historical question below one half. This argument assumes exclusion of possibilities, not merely a change in their probabilities.

As a separate check, an exhaustive enumeration over every nonconstant Boolean question in the two-, three-, and four-town cases gave maxima of 2, 3, and 4 resolving observations out of 4, 6, and 8. Restricted to balanced questions the counts were 2 in each case. The generalizations above have not been formalized in Lean.

## What survives the objections?

| Proposed target or change | Consequence |
| --- | --- |
| “What seal is on the impression I will receive?” | Guaranteed answer. The target now depends on the archive's draw. In a single unchanged mixed history either answer can result. |
| “Name a town and correctly describe its seal.” | Guaranteed success on a perfectly intelligible request. More than one answer can be correct in a single history. This is a serious reason to allow *mention-some* questions. |
| “What are both seals?” with partial progress counting | Guaranteed progress on a fixed historical question. The project need not expect to settle it completely. |
| “Did at least one town use a sun?” | An ordinary fixed historical question. Seeing a sun settles it, seeing a moon leaves it open. Its chance is exactly one half. |
| Allow a 1/2 prospect, or let the researcher pick the office | Asking about one town now meets the rule. The strict threshold and the selector's independence matter. |

## Where the literature gets closest

- Tez Clark reviews work treating a complete answer as the aim or terminus of inquiry, develops counterexamples involving practical context and mention-some questions, and explicitly considers the move of redescribing the question after learning a fact (§2). This is a close predecessor. Our narrower move is to allow **every** prospective partition at once and put a sharp ceiling on its chance of resolution. Clark does not thereby endorse the funder's rule. [Clark, *Finding the Right Answer*](https://philarchive.org/archive/CLAFTR-3)
- Pablo Hubacher Haerle defends a prospective constraint on rational inquiry. His developed account (§§2–3) expressly allows epistemic improvement, including ruling out only some possibilities. The archive makes certain progress on the full history. It would be a mistake to present the case as a counterexample to his published norm. [*Rational Uncertainty and the Success Norm for Inquiry*](https://academic.oup.com/mind/article/135/1/24/8373737)
- The option of giving one among multiple sufficient answers is well established. Inquisitive semantics supplies exactly the kind of alternative the funder's formulation excludes. Its availability is part of the case. [Ciardelli, Groenendijk and Roelofsen, *Inquisitive Semantics*, §5.4.2](https://semanticsarchive.net/Archive/WFjYTUwN/book.pdf)
- The guarantee-only result also has a mathematical relative in deterministic common information. A nonconstant historical variable computable from every observation would be a common function of the history and observation. The connected support here precludes it. This comparison concerns guaranteed recoverability. The 1/2 calculation concerns exact resolution on individual observations. [Gács and Körner, *Common Information Is Far Less Than Mutual Information*](https://cs-web.bu.edu/faculty/gacs/papers/commoninf.pdf)
- In Boolean function theory, an input value that determines the output regardless of the other inputs is a canalizing value, equivalently a certificate using one input. The many-town calculation counts exactly these observations for binary questions. The mathematical vocabulary matters for prior-art searches. [*Certificate Complexity and Symmetry of Nested Canalizing Functions*](https://dmtcs.episciences.org/en/articles/6191)

**Open test.** Find a theory or reasoned research practice that requires both an ex ante target and a reasonable expectation of *complete* resolution of that same target. Look for an existing example that already quantifies over all redescriptions. If the best philosophical response is simply the familiar mention-some reply and the stronger bound changes no verdict, retain this as an instructive illustration.

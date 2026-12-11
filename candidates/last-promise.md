# The last promise standing

**Status, 11 December 2026.** Two formal results are checked. The observation problem reduces to a familiar mathematical model. The open question is whether it exposes a live philosophical mistake about directed obligations.

## A promise that no individual waiver reveals

A printer makes three separate promises, one to each of Ada, Ben, and Cy. Each person can release the printer from the promise made to that person. Consider two possible histories.

- **Ordinary promises.** Each person was promised a print.
- **The exhibition condition.** Ada and Ben were each promised a print. Cy was promised a print **and that at least one other person would receive one**. Cy wants a shared exhibition.

The two histories have exactly the same answers to every question of the form “Would this delivery plan keep all outstanding promises if nobody, or just this named person, released the printer?” This holds even for plans that fail. As long as Ada or Ben retains a claim, keeping all promises already guarantees a second recipient. If Cy alone releases the printer, Cy's extra condition is gone.

Now Ada and Ben both release the printer, and only Cy gets a print. In the first history every outstanding promise is kept. In the second the printer wrongs Cy. Releasing a promise permits delivery to the releaser to be skipped. It does not forbid voluntary delivery or give the releaser control over a separate assurance made to Cy.

## Which claims conflict?

1. Both histories are possible, with the specified promise contents and holders.
2. Releasing a promise removes that named commitment. A plan keeps all remaining commitments exactly when it satisfies each surviving promise on its own terms.
3. Once all initially permissible plans and all permissible plans after each possible individual release are known, those data suffice to determine every joint-release judgment.

The two histories agree on the proposed inputs and disagree on a required output. Claim 3 must go if 1 and 2 stand. It is an attractive compression of a moral record. We have found support for ordinary holders' release powers, but **no evidence so far that claim 3 itself commands broad assent**. Anyone who keeps an account of what each person was actually promised can handle the case.

## How little could be missing?

There are eight release sets and eight delivery plans. **Of the 64 answers, exactly one differs.** Even knowing how the parties fare when *all three* release the printer does not supply the missing answer.

The construction works with any number of other claimants. For a fixed plan, let Wᵢ mean that person i released the printer and Dᵢ that i was served. Ordinary compliance requires Wᵢ or Dᵢ for every i. The other history additionally requires that Cy released the printer or somebody besides Cy was served. They differ precisely when all the others released the printer, Cy did not, and Cy alone was served. With k+1 other people, every test involving at most k releases misses the difference.

There is also a positive result. Ask what would keep all promises **if everyone except Ada released the printer**. This recovers Ada's performance condition for every plan. Repeat for each holder. To decide a joint case, check only the conditions belonging to people who have kept their claims. This recovers every joint answer. It assumes each surviving promise has fixed contents and release does not rewrite another holder's promise. Three holders are the minimum for the failure of one-at-a-time testing in this model: with two, the only untested release set releases everyone, which makes all plans compliant.

[Lean proof](../formal/Waivers.lean). `exactDifference` gives the general characterization. `sameIndividual`, `jointAnswer`, and `noPredictor` check the mismatch and prove the data cannot support an invariably correct prediction. `lastHolder` and `reconstruct` prove the positive result.

## Where the literature gets closest

- Crescente Molina treats control by the promisee, third parties with interests in performance, and interlocking promises. Those distinctions make the case realistic. They also supply an immediate response: retain each directed undertaking. See the discussion of Guido, Aldo, and Octavio. [*Promises, Rights, and Deontic Control*](https://doi.org/10.1007/s10982-020-09380-9)
- Brendan de Kenessey distinguishes constraint and accountability relations, and qualifies the scope of waivability (§1). This supports studying named holders and who is wronged. It gives no reason to ascribe claim 3 to de Kenessey. [*Two Concepts of Directed Obligation*](https://doi.org/10.1111/phpr.13083)
- Lewis explicitly distinguishes deleting an item from a list of commands from granting a permission that partly undoes several commands (§2). Our operation is the former with named holders. His point already precludes treating a bare list of permissible outcomes as an obviously adequate dynamic model. Rothschild and Yablo revisit the richer update problem. [Lewis, *A Problem about Permission*](https://www.andrewmbailey.com/dkl/Problem_Permission.pdf) · [Rothschild and Yablo on permissive updates](https://semanticsarchive.net/Archive/zY1NDY1O/permission.pdf)
- The formal observation rule is the noiseless group-testing rule. For a given plan, label its unsatisfied promises “defective” and pool the unwaived holders. Failure means the pool contains a defective item. Testing each singleton recovers all individual statuses. This exact dictionary substantially weakens any claim to mathematical novelty. Coalition logic also distinguishes individual from joint powers, although its usual question is which outcomes agents can force against other agents. [Aldridge, Johnson and Scarlett, §1](https://research-information.bris.ac.uk/files/211365296/Group_Testing_An_Information_Theory_Perspective_2_1_.pdf) · [*Reasoning About Power in Games*, §2](https://plato.stanford.edu/entries/logic-power-games/)

**Open test.** Search for an actual account of who is wronged that individuates claims solely by *whole-system compliance after each person's unilateral release*. An account that records each person's full claim content is already immune. If no philosophical target emerges, archive the construction as an application of group testing.

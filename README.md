# Contradiction

A search for overlooked sets of philosophical claims that are plausible individually and impossible together. Fitch's knowability paradox and Myers' paradox set the standard for what makes a case worth pursuing. They are comparison cases, not discoveries of this project.

## Research notebook

| Investigation | What has been checked | Standing |
| --- | --- | --- |
| [The sealed archive](candidates/sealed-archive.md) | A researcher is certain to answer a historical question. Every informative, single-answer question about the same history fixed in advance has at most a 1/2 chance of being settled. | Strongest lead. A close philosophical precedent explicitly discusses retrospective redescription. The prospective bound and its philosophical significance are under review. |
| [The last promise standing](candidates/last-promise.md) | Two sets of promises agree on 63 of 64 possible judgments and on every one-person waiver. The remaining judgment differs. A different set of individual tests recovers all joint judgments. | Secondary lead. The mathematics has a standard interpretation in group testing. An advocate for the disputed philosophical principle remains to be found. |

Neither entry is an established new paradox. Each note gives a derivation, the premise doing the most work, an escape, and the closest prior work located. The [search log](SEARCH_LOG.md) also records approaches set aside after searching beyond their original terminology.

## Continue or reproduce the work

Start with the [handoff](HANDOFF.md) for open questions and the [research method](METHOD.md) for how to investigate a lead. Both are editable as the evidence changes.

With Lean installed through elan, run these commands from this directory. Both files use Lean core, with the version pinned in `lean-toolchain`.

```sh
lean formal/Archive.lean
lean formal/Waivers.lean
```

The proofs verify mathematical claims about the stated models. The case notes separately assess who accepts the premises and what the literature already contains.

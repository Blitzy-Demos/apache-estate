# Estate Pins

The twelve submodules of the collection repository, each pinned to a specific release tag.

**Parent repository:** `github.com/Blitzy-Demos/apache-estate`
**Forks:** `github.com/Blitzy-Demos/<name>`, one per row
**Pinned:** 2026-12-01 · **Release data:** GitHub API, 2026-11-30 / 2026-12-01
**Run target:** not set — the pins are fixed, the freeze date is not

## Why the pins are not all current

Two groups, pinned on opposite principles.

**The integration path** carries the four invariants and the glue. It is pinned within about eighteen months of current, so the routes are not fighting dead APIs or removed endpoints. A deliberately ancient Fineract would make run 2 a study of API archaeology rather than of integration.

**The remediation surface** is where run 1 does its work. Nothing in the glue depends on these, so they are pinned two to five years back, which is what gives them real unpatched advisories instead of synthetic ones. This is also what buys the estate its version skew: a real enterprise estate is not uniformly current, and pinning old costs nothing.

Two of twelve are two or more years behind: both `guacamole` repositories, at 3.0 years. The other ten sit between 0.9 and 1.4 years.

## Integration path — pinned recent

| Fork | Pinned tag | Released | Behind | Tracking branch | Role |
|---|---|---|---|---|---|
| `ofbiz-framework` | `release24.09.05` | 2026-01-14 | 0.9 y | `trunk` | System of record — orders. Source of the idempotency key |
| `fineract` | `1.14.0` | 2025-12-22 | 0.9 y | `develop` | System of record — double-entry ledger |
| `kafka` | `4.1.1` | 2025-10-26 | 1.1 y | `trunk` | The spine. At-least-once delivery |
| `solr` | `releases/solr/9.10.0` | 2025-11-02 | 1.1 y | `main` | Search. Needs a route |
| `unomi` | `unomi-root-3.0.0` | 2025-11-04 | 1.1 y | `master` | Profiles. Needs a route |
| `syncope` | `syncope-4.0.2` | 2025-10-20 | 1.1 y | `master` | Identity. Invariant 4 depends on it |
| `james-project` | `james-project-3.9.0` | 2025-09-25 | 1.2 y | `master` | Mail. Zero Kafka integration — needs a route |
| `camel` | `camel-4.14.0` | 2025-08-15 | 1.3 y | `main` | Routes. 4.14 is an LTS line, so a real estate would sit here |
| `druid` | `druid-34.0.0` | 2025-08-11 | 1.3 y | `master` | Native Kafka indexing — the one consumer needing no glue |
| `superset` | `5.0.0` | 2025-06-23 | 1.4 y | `master` | Dashboards. Reads Druid, never the ledger's tables |

## Remediation surface — pinned old

| Fork | Pinned tag | Released | Behind | Tracking branch | Role |
|---|---|---|---|---|---|
| `guacamole-client` | `1.5.4` | 2023-12-04 | 3.0 y | `main` | Remote access |
| `guacamole-server` | `1.5.4` | 2023-11-22 | 3.0 y | `main` | Remote access. C, breaking the JVM monoculture |

## Three findings from resolving the tags

**Knox has no `v2.0.0-release` tag.** Only `v2.0.0-RC1` and `v2.0.0-RC2` exist. The project tags release candidates and does not tag the release itself, so the last stable release tag before the recent 2.1.1 and 3.0.0 is `v1.6.1-release` from December 2021. The five-year gap is a tagging convention, not a data error — and an estate pinned to the last clearly-tagged stable release is exactly the artifact a real enterprise produces.

**Eight of twelve publish tags but no GitHub Releases.** `ofbiz-framework`, `kafka`, `camel`, `solr`, `james-project`, `unomi` and both `guacamole` repos. Their dates came from resolving each tag to its commit date via GraphQL, not from a release feed.

**Superset's release feed is mostly Helm charts.** Of its 100 most recent releases, the great majority are `superset-helm-chart-*`. The application versions had to be filtered out separately.

## Rules

- **Never rebase or force-push a fork.** It rewrites history, and the next ingestion re-counts lines already paid for.
- **Pin before onboarding.** Onboard `main` and then pin to an old tag and you have paid to ingest a tree that is not the estate.
- **Run 1 edits submodule source.** That is why the forks exist — Blitzy ingests a read-only submodule for context but cannot push to it.
- **Run 2 does not edit submodules.** The glue lives in the parent.
- **Changing a pin requires a new parent tag and a logged reason.** `estate-v1` is frozen once the invariants are committed red.

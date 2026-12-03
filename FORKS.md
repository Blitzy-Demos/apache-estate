# Fork List

Twelve Apache repositories to fork into `github.com/Blitzy-Demos`, in the order `assemble.sh` adds them.

## Why forks and not the upstream repos

Blitzy ingests a read-only submodule for context but **cannot push code changes to it** — its agents attempt the push and error on rejection. The `apache/*` repositories are read-only to us, and run 1 is security remediation, which edits submodule source. Without forks, run 1 fails on its first push.

The Blitzy docs give this exact remedy: *"If the submodule is in a different organization, fork it into your org and point the URL at the fork."*

A fork also carries every tag, so the old pins in `PINS.md` resolve inside the fork with no extra work. Apache-2.0 requires `LICENSE` and `NOTICE` to travel with the code; a fork preserves both automatically.

## The twelve

| # | Upstream | Fork | ~Lines | Group |
|---|---|---|---|---|
| 1 | `apache/ofbiz-framework` | `Blitzy-Demos/ofbiz-framework` | 724k | integration |
| 2 | `apache/fineract` | `Blitzy-Demos/fineract` | 2.39M | integration |
| 3 | `apache/kafka` | `Blitzy-Demos/kafka` | 2.37M | integration |
| 4 | `apache/camel` | `Blitzy-Demos/camel` | 6.13M | integration |
| 5 | `apache/solr` | `Blitzy-Demos/solr` | 1.18M | integration |
| 6 | `apache/james-project` | `Blitzy-Demos/james-project` | 1.17M | integration |
| 7 | `apache/unomi` | `Blitzy-Demos/unomi` | 284k | integration |
| 8 | `apache/syncope` | `Blitzy-Demos/syncope` | 542k | integration |
| 9 | `apache/druid` | `Blitzy-Demos/druid` | 2.46M | integration |
| 10 | `apache/superset` | `Blitzy-Demos/superset` | 2.20M | integration |
| 11 | `apache/guacamole-client` | `Blitzy-Demos/guacamole-client` | ~180k | remediation |
| 12 | `apache/guacamole-server` | `Blitzy-Demos/guacamole-server` | ~124k | remediation |

**Total ≈ 19.8M lines.** Onboarded once, as one collection project.

## Before running anything

1. **Create `Blitzy-Demos/estate`** as the parent repository. The glue lives here; no submodule is edited for run 2.
2. **Grant the Blitzy integration access to the parent *and* all twelve forks.** Not just the parent — a missing child means empty directories and nothing to ingest.
3. **Confirm the onboarding quota covers 23.4M lines** across the whole study, *before* onboarding. Onboarding has no overage path: once the allowance is spent, further ingestion is refused rather than billed.
4. **Name the working branches** so pull requests against the forks do not read as attempted upstream contributions to Apache.

## Fork commands

`assemble.sh` runs these. Listed here so the set is reviewable without reading the script.

```bash
for r in ofbiz-framework fineract kafka camel solr james-project unomi syncope \
         druid superset airflow nifi cloudstack tomcat guacamole-client \
         guacamole-server shardingsphere ranger atlas knox; do
  gh repo fork "apache/$r" --org Blitzy-Demos --clone=false
done
```

Forking repositories this large is not instant. `camel` at 6.13M lines and `airflow` at 2.71M take time to copy, and `gh` returns before GitHub finishes. Confirm all twelve exist and are non-empty before adding submodules.

## What this does not cover

CardDemo and VistA-M are separate codebases with their own snapshots, not part of this collection. Their forks, pins and oracles are tracked separately.

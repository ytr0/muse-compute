# muse-compute

Compute experiments and verification builds for this repository's projects,
run on GitHub Actions through a small harness controlled by a local CLI
(`gha` wrapper on the operator machine).

## How it works

1. The wrapper commits a job to `jobs/<job_id>/` (`run.sh` + `meta.json`) on a
   short-lived branch `jobs/<job_id>` and dispatches the `harness` workflow
   on `main` with that commit SHA.
2. The workflow checks out exactly that SHA, runs `jobs/<job_id>/run.sh`
   (working directory = the job directory; write outputs to `./outputs/`),
   and uploads an artifact `result-<job_id>` containing:
   - `result.json` (job_id, job_sha, exit_code, timed_out, timestamps, outputs)
   - `stdout.log` / `stderr.log`
   - `outputs/` (files the job produced)
3. Artifacts are kept for 7 days. The wrapper downloads them and reports the
   result locally.

## Rules

- Trigger is `workflow_dispatch` only. No push / pull_request triggers.
- No secrets are stored in this repository, ever. Job scripts must not
  contain credentials, tokens, personal data, or local paths. The wrapper
  scans `run.sh` for common secret patterns before pushing and aborts on a hit.
- Public repository: everything committed, every log and every artifact is
  visible to anyone. Treat job inputs and outputs as publishable.
- Jobs are experiments, verification and builds belonging to this repository.
  No mining, no scraping of third-party services, no bulk unrelated compute.
  Keep concurrency at 1 and default timeouts short (default 60 min, max 350).
- Runner: standard GitHub-hosted Linux, 4 vCPU / 16 GB RAM / 14 GB SSD,
  one job up to 6 hours.

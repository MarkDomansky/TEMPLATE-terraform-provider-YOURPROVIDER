# Repo-local notes — the template repo itself

Rules that apply to **this** repository only, on top of the shared contract in
`CLAUDE.md`. This file is not part of the managed file set, so template syncs
never overwrite or restore it: a repo created from this template can delete it
outright, or replace the contents with its own local rules.

## No `beta` branch, no release

`CLAUDE.md` says to squash PRs into `beta` for prereleases and merge `beta`
into `main` with a real merge commit for GA. That does not apply here.

The template ships no installable provider, and repos consume it as a file
copy from a ref (`template-sync.yml` checks out `main`), never as a versioned
artifact — so a prerelease channel would have no consumer. Work lands as PRs
into `main`.

The `publish` job in `release.yml` is guarded off by repository name, so the
pipeline still builds and smoke-tests here but never tags or uploads
`terraform-provider-yourprovider` artifacts.

The `CLAUDE.md` rules are what repos created from this template inherit, and
they are correct there — do not "fix" them to match this repo.

## go.mod tracks this repo's engine pin

`CLAUDE.md` tells forks never to edit go.mod. Here the template owns it, and
every template sync ships it to every fork, so keep its engine `require` line
equal to `engine_version` in `provider/settings.tfps.json` and change both in
the same commit:

```powershell
go mod edit -require=github.com/markdomansky/terraform-provider-powershell@v<version>
```

Builds never compile against this line (Update-Engine.ps1 re-resolves it
first), but IDEs, `go mod tidy` and plain `go` commands without a go.work do,
so a stale line shows the wrong engine API. Commit only that one line - not
the `// indirect` block `go mod tidy` / Update-Engine.ps1 adds, which is
churn every sync would push into forks.

The Dependency Updates workflow does this for you: in this repo (and only
here, matched by `TEMPLATE_REPO`) it passes `-SyncGoMod`, so its PR moves
`engine_version` and the go.mod line together. Forks get the new go.mod line
from the next template sync, never from their own dependency PRs. The
template's `provider/modules.json` stays empty, because the sample calls no
modules.

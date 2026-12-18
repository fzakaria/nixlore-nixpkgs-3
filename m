From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] .github: Bump korthout/backport-action from 5.0.0 to 5.1.0
Date: Fri, 18 Dec 2026 11:23:33 +0000
Message-ID: <604167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604167
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [korthout/backport-action](https://github.com/korthout/backport-action) from 5.0.0 to 5.1.0.

Release notes
*Sourced from korthout/backport-action's releases <https://github.com/korthout/backport-action/releases>.*
<blockquote>
<h2>Backport-action v5.1.0</h2>
<h2>What's Changed</h2>
Thanks to a contribution by `@​nikolas-sapa` <https://github.com/nikolas-sapa>, a comment that GitHub rejects no longer fails the job with `comment_style: legacy` (the default). Previously, when GitHub rejected the comment on the original pull request, the job failed after that target branch. The remaining target branches were never backported, and no outputs were set. A rejected comment on the backport pull request did the same.
Now the action logs the failure, for example `Failed to create comment on original pull request: &lt;the error&gt;`, and continues as if the comment had been posted. It backports to the remaining target branches and sets its outputs, like `was_successful` and `created_pull_numbers`. A failed backport still reports `was_successful: false`. The `summary` comment style already worked this way.
No configuration needed. This is a bug fix released in a new minor version, because it creates backport pull requests where runs used to fail.

- Keep backporting when a legacy comment fails by `@​nikolas-sapa` <https://github.com/nikolas-sapa> in korthout/backport-action#866 <https://redirect.github.com/korthout/backport-action/pull/866>

<h2>New Contributors</h2>

- `@​nikolas-sapa` <https://github.com/nikolas-sapa> made their first contribution in korthout/backport-action#866 <https://redirect.github.com/korthout/backport-action/pull/866>

<h2>Updated dependencies</h2>

- Update korthout/backport-action action to v5 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#851 <https://redirect.github.com/korthout/backport-action/pull/851>
- Update madhead/semver-utils digest to b1422b4 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#853 <https://redirect.github.com/korthout/backport-action/pull/853>
- Lock file maintenance by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#868 <https://redirect.github.com/korthout/backport-action/pull/868>
- Update dependency vitest to v5.1.1 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#871 <https://redirect.github.com/korthout/backport-action/pull/871>
- Lock file maintenance by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#872 <https://redirect.github.com/korthout/backport-action/pull/872>
- Update dependency `@​types/node` to v24.19.3 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#874 <https://redirect.github.com/korthout/backport-action/pull/874>
- Update dependency vitest to v5.1.2 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#876 <https://redirect.github.com/korthout/backport-action/pull/876>
- Update dependency `@​types/node` to v24.19.4 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#875 <https://redirect.github.com/korthout/backport-action/pull/875>
- Lock file maintenance by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#879 <https://redirect.github.com/korthout/backport-action/pull/879>
- Lock file maintenance by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#881 <https://redirect.github.com/korthout/backport-action/pull/881>
- Update dependency prettier to v3.10.2 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#867 <https://redirect.github.com/korthout/backport-action/pull/867>
- Update actions/create-github-app-token action to v3.4.0 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#870 <https://redirect.github.com/korthout/backport-action/pull/870>
- Update actions/setup-node action to v7.2.0 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#880 <https://redirect.github.com/korthout/backport-action/pull/880>

<h2>Maintenance changes</h2>

- Keep the draft release on its tag when updating notes by `@​korthout` <https://github.com/korthout> in korthout/backport-action#854 <https://redirect.github.com/korthout/backport-action/pull/854>
- Track default changes promised to a future major by `@​korthout` <https://github.com/korthout> in korthout/backport-action#860 <https://redirect.github.com/korthout/backport-action/pull/860>
- Point contributors and agents to the roadmap by `@​korthout` <https://github.com/korthout> in korthout/backport-action#864 <https://redirect.github.com/korthout/backport-action/pull/864>
- Hold contributions to the maintainer's own bar by `@​korthout` <https://github.com/korthout> in korthout/backport-action#882 <https://redirect.github.com/korthout/backport-action/pull/882>

**Full Changelog**: https://github.com/korthout/backport-action/compare/v5.0.0...v5.1.0 <https://github.com/korthout/backport-action/compare/v5.0.0...v5.1.0>
</blockquote>

Commits

- `9dce6d1` <https://github.com/korthout/backport-action/commit/9dce6d167545b056008566103faa694b173d3b3f> dist: release 5.1.0
- `5497796` <https://github.com/korthout/backport-action/commit/5497796ac67412f11f64d35c7eb957954ffc3a33> Merge pull request #880 <https://redirect.github.com/korthout/backport-action/issues/880> from korthout/renovate/actions-setup-node-7.x
- `2aa9adc` <https://github.com/korthout/backport-action/commit/2aa9adc3eee4b8538d88f8e41b3627e7784348d8> Merge pull request #870 <https://redirect.github.com/korthout/backport-action/issues/870> from korthout/renovate/actions-create-github-app-toke...
- `9dc15a1` <https://github.com/korthout/backport-action/commit/9dc15a1f85551a78ed368d9acd26ad0672c1e020> Merge pull request #867 <https://redirect.github.com/korthout/backport-action/issues/867> from korthout/renovate/prettier-3.x
- `5847ca9` <https://github.com/korthout/backport-action/commit/5847ca916e9113714b3d009ba57ece9ada7ff162> Merge pull request #882 <https://redirect.github.com/korthout/backport-action/issues/882> from korthout/korthout/contribution-merge-bar
- `d8fd1f2` <https://github.com/korthout/backport-action/commit/d8fd1f266fa18cf89c4e9e26b6829e654ef4c14d> dist: build new artifacts
- `19bf67b` <https://github.com/korthout/backport-action/commit/19bf67bb593ef687404394c5e5c7ed685232032b> Merge pull request #866 <https://redirect.github.com/korthout/backport-action/issues/866> from nikolas-sapa/fix/825-legacy-comment-failure
- `9d39646` <https://github.com/korthout/backport-action/commit/9d396469c099020095a540d09bd42fb779389e6b> Drop the comments on the legacy comment guards
- `cc502a3` <https://github.com/korthout/backport-action/commit/cc502a319c943f4565c20a11b630cfd4ab2a95b3> Set the backport pull request numbers in the test setup
- `9446da9` <https://github.com/korthout/backport-action/commit/9446da9ecd7e5638f08dca1f2eb020a0bd51c859> Name the failed-backport comment test in domain terms
- Additional commits viewable in compare view <https://github.com/korthout/backport-action/compare/ad272ff24e4a8593bf18a951a154ae6af93b26b8...9dce6d167545b056008566103faa694b173d3b3f>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=korthout/backport-action&package-manager=github_actions&previous-version=5.0.0&new-version=5.1.0)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

Dependabot will resolve any conflicts with this PR as long as you don't alter it yourself. You can also trigger a rebase manually by commenting `@dependabot rebase`.

[//]: # (dependabot-automerge-start)
[//]: # (dependabot-automerge-end)

---

Dependabot commands and options
You can trigger Dependabot actions by commenting on this PR:
- `@dependabot rebase` will rebase this PR
- `@dependabot recreate` will recreate this PR, overwriting any edits that have been made to it
- `@dependabot show <dependency name> ignore conditions` will show all of the ignore conditions of the specified dependency
- `@dependabot ignore this major version` will close this PR and stop Dependabot creating any more for this major version (unless you reopen the PR or upgrade to it yourself)
- `@dependabot ignore this minor version` will close this PR and stop Dependabot creating any more for this minor version (unless you reopen the PR or upgrade to it yourself)
- `@dependabot ignore this dependency` will close this PR and stop Dependabot creating any more for this dependency (unless you reopen the PR or upgrade to it yourself)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/604167
base-commit: 13025af01f69a40e0d97d48e22f282edbeaf95d8

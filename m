From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Nixos/system: make tmpfiles generation backend switchable; Nixos/system: added tmpfiles generator seedfiles; nixos/tests: tmpfiles switchable behaviour test; seedfiles: added passthru tests to verify tmpfiles generation behaviour
Date: Wed, 16 Dec 2026 21:23:47 +0000
Message-ID: <598753.r6380670359@nixpkgs.nixlore.dev>
In-Reply-To: <598753@nixpkgs.nixlore.dev>
References: <598753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598753#pullrequestreview-6380670359
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216212347.1gNT1YiPgDVmvKSRCmHPvExVPvQO1tuSmnRa5gGTIbg@z>

Changes requested.

The PR's base branch is set to `staging-nixos`, but 69 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging-nixos` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-nixos HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto 1880f3cdae30e7917dc1c1358470125111b7214b bbdc3f0704df23ff7e523a4bbb1ae7dbc204d8af
  git push --force-with-lease
  ```

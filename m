From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] azurite: enable strictDeps, structuredAttrs, fix unpatched shebang, use tag
Date: Sun, 27 Dec 2026 01:44:01 +0000
Message-ID: <607845.r6518534955@nixpkgs.nixlore.dev>
In-Reply-To: <607845@nixpkgs.nixlore.dev>
References: <607845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607845#pullrequestreview-6518534955
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227014401.3ieWNUvoatCAKzCLwY0pg9y1Wg7Vscanr8XB_RLxNaM@z>

The PR's base branch is set to `staging`, but 408 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto ff703c057b1ef065fcd36242b8c6c7f6183858e5 b132352ce81d4962b0ce2c991f119376b50005f5
  git push --force-with-lease
  ```

From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: unbreak pcre-light, postgresql-simple-interval, one-time-password
Date: Thu, 31 Dec 2026 19:57:07 +0000
Message-ID: <609932.r6578242668@nixpkgs.nixlore.dev>
In-Reply-To: <609932@nixpkgs.nixlore.dev>
References: <609932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609932#pullrequestreview-6578242668
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231195707.rZh8G9piAbjVSsHNdLr7ZGyliay9SscQ9FiqhC0EyTo@z>

Changes requested.

The PR's base branch is set to `haskell-updates`, but 249 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `haskell-updates` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/haskell-updates HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto a67209830a416c7cac54ce3ce70ee71bf1a30675 5b761becde69e151dd09e12ef969e929d912afc2
  git push --force-with-lease
  ```

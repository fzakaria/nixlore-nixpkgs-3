From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sentry-sdk: 2.74.0 -> 3.1.0
Date: Thu, 24 Dec 2026 09:48:20 +0000
Message-ID: <606803.r6494336538@nixpkgs.nixlore.dev>
In-Reply-To: <606803@nixpkgs.nixlore.dev>
References: <606803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606803#pullrequestreview-6494336538
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094820.ZjNusgPXNzb8RAu8dBnEfCBGlP-57uGWztVD_sFOCSc@z>

Changes requested.

The PR's base branch is set to `staging`, but 13 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto 0246c872ce390aecd29c5fde450eddec30de4368 a9b5e7971fc33dc2d674d54cb53636b1f38c333f
  git push --force-with-lease
  ```

From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] entroly: init at 1.0.93; python3Packages.entroly: init at 1.0.93; python3Packages.entroly-core: init at 1.0.93;
Date: Tue, 15 Dec 2026 17:46:28 +0000
Message-ID: <522675.r6356900095@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675#pullrequestreview-6356900095
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215174628.uQPnRCTKXQPlN0_PfNoiykFCoGuASJ5p1Volgei_JVA@z>

Changes requested.

The PR's base branch is set to `master`, but 2345 commits from the `staging` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `master` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/master HEAD) $(git merge-base upstream/staging HEAD)
  git rebase --onto 0e38b80e89954d74990f056730ca713b6d95cdd6 0235db8a11ba35df15ef7b924aba752217daddc5
  git push --force-with-lease
  ```

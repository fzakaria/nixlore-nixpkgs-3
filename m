From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.colcon: modernizing, enabled now working tests, added changelog; python3Packages.colcon-argcomplete: modernizing, enabled now working tests, added changelog
Date: Mon, 21 Dec 2026 12:29:19 +0000
Message-ID: <600364.r6440104227@nixpkgs.nixlore.dev>
In-Reply-To: <600364@nixpkgs.nixlore.dev>
References: <600364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600364#pullrequestreview-6440104227
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221122919.E0lVgVZiAVnZWLrFn1_iif8TK1nivUCk9avKW3VJ25w@z>

Changes requested.

The PR's base branch is set to `master`, but 6 commits from the `staging-nixos` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging-nixos` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `master` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/master HEAD) $(git merge-base upstream/staging-nixos HEAD)
  git rebase --onto bfa16c535bd93bec20d41c97927ef1eac8790a43 c7ddd790eb646fdc541d8e5b4970a46270da6cfd
  git push --force-with-lease
  ```

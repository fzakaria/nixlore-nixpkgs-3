From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fstrim: disable by default in containers
Date: Sat, 26 Dec 2026 06:58:48 +0000
Message-ID: <556531.r6513006557@nixpkgs.nixlore.dev>
In-Reply-To: <556531@nixpkgs.nixlore.dev>
References: <556531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556531#pullrequestreview-6513006557
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226065848.xTN_hvisfLvSSqhC2SWGUjAjKTdwuZMMRBCChiWtvYA@z>

Changes requested.

The PR's base branch is set to `staging-nixos`, but 5 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging-nixos` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-nixos HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto dc6ea0273c338051f4e9a3cbfc6f6525e1a04aa0 4985d5cb18c4280ae89f4a3212c6db865c7a87f0
  git push --force-with-lease
  ```

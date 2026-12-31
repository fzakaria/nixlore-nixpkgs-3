From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt{5,6}.qtbase: fix certificate check for IPv6 addresses
Date: Thu, 31 Dec 2026 17:44:46 +0000
Message-ID: <609911.r6577074631@nixpkgs.nixlore.dev>
In-Reply-To: <609911@nixpkgs.nixlore.dev>
References: <609911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609911#pullrequestreview-6577074631
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231174446.k-2LhYrelubg5pc-k1B6zlnRbQBgyxHwC2w0v6YRCwA@z>

Changes requested.

The PR's base branch is set to `staging-next`, but 6 commits from the `staging` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging-next` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-next HEAD) $(git merge-base upstream/staging HEAD)
  git rebase --onto 2db26c53ecdcdef0168728a981e1b8f938f0c9d4 e4557c8da9f374a5b2cd5d56a9088c5c1306fe31
  git push --force-with-lease
  ```

From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-26.11] rhash: fix install name on Darwin
Date: Thu, 24 Dec 2026 22:56:37 +0000
Message-ID: <607048.r6501809632@nixpkgs.nixlore.dev>
In-Reply-To: <607048@nixpkgs.nixlore.dev>
References: <607048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607048#pullrequestreview-6501809632
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The PR's base branch is set to `staging-next-26.11`, but 1 commits from the `staging-26.11` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging-26.11` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging-next-26.11` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-next-26.11 HEAD) $(git merge-base upstream/staging-26.11 HEAD)
  git rebase --onto 9e174a4a2e30bb072dc5ee184507a20e706b6782 294f12e8b10bc35a13edb616a564180d7d560b02
  git push --force-with-lease
  ```

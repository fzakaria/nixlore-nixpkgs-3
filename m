From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musl: add patch for CVE-2026-107891 & OVE-20261229-0001
Date: Thu, 31 Dec 2026 04:25:06 +0000
Message-ID: <609704.r6570177711@nixpkgs.nixlore.dev>
In-Reply-To: <609704@nixpkgs.nixlore.dev>
References: <609704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609704#pullrequestreview-6570177711
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231042506.rqhTN4slX2BpDymecWUwoXdodyXzahpdZuAc1QTXOlM@z>

Changes requested.

The PR's base branch is set to `staging-nixos`, but 1145 commits from the `staging` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging-nixos` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-nixos HEAD) $(git merge-base upstream/staging HEAD)
  git rebase --onto e447a5feaf63a8403410a0d1f16616df25e4fd46 479226fb9235594ca190d1262e188bc41a953873
  git push --force-with-lease
  ```

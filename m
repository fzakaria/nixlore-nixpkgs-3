From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-auth: 2.57.0 -> 2.63.7
Date: Mon, 16 Nov 2026 01:04:09 +0000
Message-ID: <584613.r5913937738@nixpkgs.nixlore.dev>
In-Reply-To: <584613@nixpkgs.nixlore.dev>
References: <584613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584613#pullrequestreview-5913937738
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261116010409.7lze0m2GIKaP6qOPqw5orZH1FS47Eo5tMQSdJ9hLRl4@z>

The PR's base branch is set to `staging`, but 46 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto e55e9c2bc9c3266bc727f7a71c0f277768a6ef41 f56b569ce1aa736c03b0e9ec068b25da9a8a4ebd
  git push --force-with-lease
  ```

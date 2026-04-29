From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] remmina: fix missing sidebar icons on macOS
Date: Wed, 29 Apr 2026 17:46:21 +0000
Message-ID: <514651.r4199398570@nixpkgs.nixlore.dev>
In-Reply-To: <514651@nixpkgs.nixlore.dev>
References: <514651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514651#pullrequestreview-4199398570
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260429174621.GmGmlNhhw4jOiaMT1mhrdJJbJC45dOPOjmNH_r5ksLU@z>

The PR's base branch is set to `master`, but 574 commits from the `staging` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `master` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/master HEAD) $(git merge-base upstream/staging HEAD)
  git rebase --onto 4999ab7400b8f56c0459a4b1e7acb9c353149828 67497bf4bb68be9f16a8bb4cc39add7a1e9f34da
  git push --force-with-lease
  ```

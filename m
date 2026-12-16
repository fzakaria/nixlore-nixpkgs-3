From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cjson: fix CVE-2026-16554, CVE-2026-67215, CVE-2026-67216, CVE-2026-67217
Date: Wed, 16 Dec 2026 21:44:14 +0000
Message-ID: <603416.r6380960515@nixpkgs.nixlore.dev>
In-Reply-To: <603416@nixpkgs.nixlore.dev>
References: <603416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603416#pullrequestreview-6380960515
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216214414.be1XLATzuW0v6wrBGPo8JNa8svP99AdShKuJbw43Tn8@z>

Changes requested.

The PR's base branch is set to `staging`, but 79 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto 1880f3cdae30e7917dc1c1358470125111b7214b 8a7fb3bc7c62b0b5a1df5d8b2a231a44bc9c6d48
  git push --force-with-lease
  ```

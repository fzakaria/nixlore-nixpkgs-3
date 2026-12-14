From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: disable ACPI_TINY_POWER_BUTTON
Date: Mon, 14 Dec 2026 10:24:13 +0000
Message-ID: <602114.r6328690982@nixpkgs.nixlore.dev>
In-Reply-To: <602114@nixpkgs.nixlore.dev>
References: <602114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602114#pullrequestreview-6328690982
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214102413.pmiqHrLg_QZYNARiWVhM_O1oa8WcaDQ8eT1R6UAJkDU@z>

Changes requested.

The PR's base branch is set to `staging-nixos`, but 2112 commits from the `staging` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging-nixos` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-nixos HEAD) $(git merge-base upstream/staging HEAD)
  git rebase --onto 2329eece176af66bf67d4dc865045ba9143f3065 b016ba7008a8b440f1bb0c0bc074adb1405b571a
  git push --force-with-lease
  ```

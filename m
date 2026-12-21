From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_7_4: init at 7.4
Date: Mon, 21 Dec 2026 10:15:16 +0000
Message-ID: <605308.c7908785359@nixpkgs.nixlore.dev>
In-Reply-To: <605308@nixpkgs.nixlore.dev>
References: <605308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605308#issuecomment-7908785359
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-605308-to-release-26.05 origin/release-26.05
cd .worktree/backport-605308-to-release-26.05
git switch --create backport-605308-to-release-26.05
git cherry-pick -x 79bb6a76346fe47f006b40b01932b14d6b23f839
```

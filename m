From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xsdata: 26.11.1 -> 26.12
Date: Wed, 16 Dec 2026 15:29:58 +0000
Message-ID: <603232.c7776174432@nixpkgs.nixlore.dev>
In-Reply-To: <603232@nixpkgs.nixlore.dev>
References: <603232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603232#issuecomment-7776174432
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-603232-to-release-26.05 origin/release-26.05
cd .worktree/backport-603232-to-release-26.05
git switch --create backport-603232-to-release-26.05
git cherry-pick -x f6159814c7c6ac9af92ea73c36fca85426d32536
```

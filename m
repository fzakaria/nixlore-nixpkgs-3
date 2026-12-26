From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victorialogs: 1.56.0 -> 1.57.0
Date: Sat, 26 Dec 2026 12:30:51 +0000
Message-ID: <607254.c8093012532@nixpkgs.nixlore.dev>
In-Reply-To: <607254@nixpkgs.nixlore.dev>
References: <607254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607254#issuecomment-8093012532
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-607254-to-release-26.11 origin/release-26.11
cd .worktree/backport-607254-to-release-26.11
git switch --create backport-607254-to-release-26.11
git cherry-pick -x f94a1121d8dfd33ef88729aa1d65d5c1b3a15d1e
```

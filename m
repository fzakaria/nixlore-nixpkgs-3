From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-bin-unwrapped: 162.0-1 -> 162.0.1-1
Date: Sat, 26 Dec 2026 09:38:07 +0000
Message-ID: <607082.c8089898812@nixpkgs.nixlore.dev>
In-Reply-To: <607082@nixpkgs.nixlore.dev>
References: <607082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607082#issuecomment-8089898812
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-607082-to-release-26.05 origin/release-26.05
cd .worktree/backport-607082-to-release-26.05
git switch --create backport-607082-to-release-26.05
git cherry-pick -x 2940075a497665f209230694d066c449a2ecd763
```

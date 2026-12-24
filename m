From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] canaille: 0.4.5 -> 0.4.6
Date: Thu, 24 Dec 2026 11:24:29 +0000
Message-ID: <606040.c8031253543@nixpkgs.nixlore.dev>
In-Reply-To: <606040@nixpkgs.nixlore.dev>
References: <606040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606040#issuecomment-8031253543
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-606040-to-release-26.05 origin/release-26.05
cd .worktree/backport-606040-to-release-26.05
git switch --create backport-606040-to-release-26.05
git cherry-pick -x d3e6e4439d5c0e799f19bc95ba088fc41878eaa8
```

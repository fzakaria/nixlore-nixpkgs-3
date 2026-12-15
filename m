From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] salt: 3008.5 -> 3008.6
Date: Tue, 15 Dec 2026 15:57:41 +0000
Message-ID: <602492.c7741047218@nixpkgs.nixlore.dev>
In-Reply-To: <602492@nixpkgs.nixlore.dev>
References: <602492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602492#issuecomment-7741047218
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-602492-to-release-26.05 origin/release-26.05
cd .worktree/backport-602492-to-release-26.05
git switch --create backport-602492-to-release-26.05
git cherry-pick -x c16d7a0a881d3cffe3ed354a0cdaf856db462c64
```

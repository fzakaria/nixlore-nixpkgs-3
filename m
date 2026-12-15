From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mprisence: 1.9.2 -> 1.10.0
Date: Tue, 15 Dec 2026 17:48:27 +0000
Message-ID: <602742.c7744363164@nixpkgs.nixlore.dev>
In-Reply-To: <602742@nixpkgs.nixlore.dev>
References: <602742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602742#issuecomment-7744363164
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-602742-to-release-26.11 origin/release-26.11
cd .worktree/backport-602742-to-release-26.11
git switch --create backport-602742-to-release-26.11
git cherry-pick -x f0b69e27fd4e68146a8d6ffb525cc208de5ca7df
```

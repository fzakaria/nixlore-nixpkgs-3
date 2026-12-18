From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btcd: 0.27.0 -> 0.28.0
Date: Fri, 18 Dec 2026 01:45:54 +0000
Message-ID: <603987.c7827320761@nixpkgs.nixlore.dev>
In-Reply-To: <603987@nixpkgs.nixlore.dev>
References: <603987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603987#issuecomment-7827320761
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-603987-to-release-26.05 origin/release-26.05
cd .worktree/backport-603987-to-release-26.05
git switch --create backport-603987-to-release-26.05
git cherry-pick -x 50e634d50208b32832bb1db9607544b366921286
```

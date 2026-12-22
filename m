From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suitesparse-graphblas: Remove gcc-wrapper when not compiling with Jit
Date: Tue, 22 Dec 2026 02:02:16 +0000
Message-ID: <603331.c7933813901@nixpkgs.nixlore.dev>
In-Reply-To: <603331@nixpkgs.nixlore.dev>
References: <603331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603331#issuecomment-7933813901
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-603331-to-release-26.05 origin/release-26.05
cd .worktree/backport-603331-to-release-26.05
git switch --create backport-603331-to-release-26.05
git cherry-pick -x 68e07b5986d8d3b7fdaa21ae78eba4e2e2dbdca0
```

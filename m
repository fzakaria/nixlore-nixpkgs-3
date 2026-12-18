From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 8.36.0 -> 8.38.0
Date: Fri, 18 Dec 2026 14:56:03 +0000
Message-ID: <601587.c7844091531@nixpkgs.nixlore.dev>
In-Reply-To: <601587@nixpkgs.nixlore.dev>
References: <601587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601587#issuecomment-7844091531
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-601587-to-release-26.05 origin/release-26.05
cd .worktree/backport-601587-to-release-26.05
git switch --create backport-601587-to-release-26.05
git cherry-pick -x 65b5946533b1e4062c713c2b9c3ba691cf4d32ec
```

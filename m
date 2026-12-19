From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haproxy: 3.5.0 -> 3.5.1
Date: Sat, 19 Dec 2026 10:42:00 +0000
Message-ID: <603854.c7865565803@nixpkgs.nixlore.dev>
In-Reply-To: <603854@nixpkgs.nixlore.dev>
References: <603854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603854#issuecomment-7865565803
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-603854-to-release-26.05 origin/release-26.05
cd .worktree/backport-603854-to-release-26.05
git switch --create backport-603854-to-release-26.05
git cherry-pick -x 3dbc51ce169938bd21f196e59734367139eb003a
```

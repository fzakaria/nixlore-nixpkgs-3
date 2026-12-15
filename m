From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pappl: fix CVE-2026-144438; 1.4.12 -> 1.4.13 & enable Darwin
Date: Tue, 15 Dec 2026 07:26:01 +0000
Message-ID: <599528.c7727161258@nixpkgs.nixlore.dev>
In-Reply-To: <599528@nixpkgs.nixlore.dev>
References: <599528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599528#issuecomment-7727161258
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-599528-to-release-26.05 origin/release-26.05
cd .worktree/backport-599528-to-release-26.05
git switch --create backport-599528-to-release-26.05
git cherry-pick -x 22ec09c7cf5b389773c772ff1faafa008055e8af de5663da87ecabf4415513bb5d98e1a479f658e2 8a003bdd70bacfe77c09a9fc25cb98676e9859cb 27e3d0a56119a7462f4098fa4be144e94ca4bc31
```

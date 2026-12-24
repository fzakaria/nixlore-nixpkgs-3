From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fastapi: 0.162.0 -> 0.168.4
Date: Thu, 24 Dec 2026 11:51:29 +0000
Message-ID: <606723.c8031938132@nixpkgs.nixlore.dev>
In-Reply-To: <606723@nixpkgs.nixlore.dev>
References: <606723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606723#issuecomment-8031938132
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.11
git worktree add -d .worktree/backport-606723-to-staging-26.11 origin/staging-26.11
cd .worktree/backport-606723-to-staging-26.11
git switch --create backport-606723-to-staging-26.11
git cherry-pick -x f0a8e4b709f030e75cb58d24973087867df41ee6 a32ad73dfff673b223ac069931b23340772d3fcd 8d121055bcc791f9713bc25d489cc711416c7458
```

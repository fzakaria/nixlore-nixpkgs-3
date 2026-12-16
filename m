From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsoup_3: 3.8.1 -> 3.8.2
Date: Wed, 16 Dec 2026 14:23:42 +0000
Message-ID: <603040.c7774006982@nixpkgs.nixlore.dev>
In-Reply-To: <603040@nixpkgs.nixlore.dev>
References: <603040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603040#issuecomment-7774006982
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-603040-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-603040-to-staging-26.05
git switch --create backport-603040-to-staging-26.05
git cherry-pick -x 8b2555fb02a1f4520221b3f9bc1e0943e0e6fcb5
```

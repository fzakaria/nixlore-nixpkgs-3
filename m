From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.grpcio: 1.86.0 -> 1.86.1
Date: Sun, 20 Dec 2026 19:44:31 +0000
Message-ID: <604844.c7893313006@nixpkgs.nixlore.dev>
In-Reply-To: <604844@nixpkgs.nixlore.dev>
References: <604844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604844#issuecomment-7893313006
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.11
git worktree add -d .worktree/backport-604844-to-staging-26.11 origin/staging-26.11
cd .worktree/backport-604844-to-staging-26.11
git switch --create backport-604844-to-staging-26.11
git cherry-pick -x e8b1aed995cdf4044a70ac1ee72538655ca535b8
```

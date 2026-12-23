From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.shiny: 1.9.0 -> 1.11.0
Date: Wed, 23 Dec 2026 06:38:21 +0000
Message-ID: <604849.c7982517596@nixpkgs.nixlore.dev>
In-Reply-To: <604849@nixpkgs.nixlore.dev>
References: <604849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604849#issuecomment-7982517596
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-604849-to-release-26.05 origin/release-26.05
cd .worktree/backport-604849-to-release-26.05
git switch --create backport-604849-to-release-26.05
git cherry-pick -x 874bc892d2494c8a27ab1bb6e7e91a65dbda28a1 02ea238010c08f4b62d0b641b4ce22e639dd0d7d
```

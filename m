From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immich-kiosk: 0.44.2 -> 0.48.1
Date: Thu, 24 Dec 2026 15:56:37 +0000
Message-ID: <606694.c8038629357@nixpkgs.nixlore.dev>
In-Reply-To: <606694@nixpkgs.nixlore.dev>
References: <606694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606694#issuecomment-8038629357
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-606694-to-release-26.05 origin/release-26.05
cd .worktree/backport-606694-to-release-26.05
git switch --create backport-606694-to-release-26.05
git cherry-pick -x 7df096c6f6e186e1985cffd21056784bd655b7ab aa66b7d74feadf17942738359f6fd0873b4c332c
```

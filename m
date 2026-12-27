From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rke2: update all packages
Date: Sun, 27 Dec 2026 16:54:23 +0000
Message-ID: <605238.c8125539220@nixpkgs.nixlore.dev>
In-Reply-To: <605238@nixpkgs.nixlore.dev>
References: <605238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605238#issuecomment-8125539220
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-605238-to-release-26.11 origin/release-26.11
cd .worktree/backport-605238-to-release-26.11
git switch --create backport-605238-to-release-26.11
git cherry-pick -x 9db1b4cc2e715855b9d117991b5a2f8bb5fb1c39 943f9492b322781809ea4cc20284e9746871d66d 0bd6502806ce340bdd0cdf3d2a3c087cc43b04d5
```

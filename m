From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.datamodel-code-generator: 0.71.0 -> 0.116.0
Date: Sat, 26 Dec 2026 06:34:43 +0000
Message-ID: <567856.c8086695019@nixpkgs.nixlore.dev>
In-Reply-To: <567856@nixpkgs.nixlore.dev>
References: <567856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567856#issuecomment-8086695019
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-567856-to-release-26.05 origin/release-26.05
cd .worktree/backport-567856-to-release-26.05
git switch --create backport-567856-to-release-26.05
git cherry-pick -x f9c49a6aa60efa1750fe5529b9e9a1a62b1781a4 d1f0786f9419364a30b65159b162c486f39cc17d
```

From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openobserve{,-ee}: 1.2.0 -> 1.3.0
Date: Wed, 23 Dec 2026 19:22:47 +0000
Message-ID: <606356.c8005746244@nixpkgs.nixlore.dev>
In-Reply-To: <606356@nixpkgs.nixlore.dev>
References: <606356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606356#issuecomment-8005746244
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-606356-to-release-26.11 origin/release-26.11
cd .worktree/backport-606356-to-release-26.11
git switch --create backport-606356-to-release-26.11
git cherry-pick -x ded1b037bb2ca8865230280a58a17bdee40df3d0
```

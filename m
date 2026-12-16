From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Virtualbox: 7.2.22 -> 7.2.24
Date: Wed, 16 Dec 2026 12:55:44 +0000
Message-ID: <603167.c7771359777@nixpkgs.nixlore.dev>
In-Reply-To: <603167@nixpkgs.nixlore.dev>
References: <603167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603167#issuecomment-7771359777
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-603167-to-release-26.11 origin/release-26.11
cd .worktree/backport-603167-to-release-26.11
git switch --create backport-603167-to-release-26.11
git cherry-pick -x e2d45a1a5ce71f6dc1ac2367819b6d1f87c11c2f 9739ae0761edeb38d0088a9f0ce331e28a6cfa2b
```

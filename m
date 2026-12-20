From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cliproxyapi: 8.1.31 -> 8.1.32
Date: Sun, 20 Dec 2026 07:10:05 +0000
Message-ID: <604802.c7882397640@nixpkgs.nixlore.dev>
In-Reply-To: <604802@nixpkgs.nixlore.dev>
References: <604802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604802#issuecomment-7882397640
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-604802-to-release-26.11 origin/release-26.11
cd .worktree/backport-604802-to-release-26.11
git switch --create backport-604802-to-release-26.11
git cherry-pick -x df8e81244eb39e6b1caeb2d610989c35e379ab2d
```

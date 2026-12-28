From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ioquake3: 0-unstable-2026-11-04 -> 0-unstable-2026-12-26
Date: Mon, 28 Dec 2026 12:07:24 +0000
Message-ID: <607795.c8149691724@nixpkgs.nixlore.dev>
In-Reply-To: <607795@nixpkgs.nixlore.dev>
References: <607795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607795#issuecomment-8149691724
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-607795-to-release-26.11 origin/release-26.11
cd .worktree/backport-607795-to-release-26.11
git switch --create backport-607795-to-release-26.11
git cherry-pick -x 0d88d1225a2c059f7882158ca04aa5f70838b20e
```

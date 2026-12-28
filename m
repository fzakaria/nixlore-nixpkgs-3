From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.tw: 1.3.0 -> 1.3.1
Date: Mon, 28 Dec 2026 16:30:34 +0000
Message-ID: <608260.c8156939423@nixpkgs.nixlore.dev>
In-Reply-To: <608260@nixpkgs.nixlore.dev>
References: <608260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608260#issuecomment-8156939423
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-608260-to-release-26.11 origin/release-26.11
cd .worktree/backport-608260-to-release-26.11
git switch --create backport-608260-to-release-26.11
git cherry-pick -x 5c31f8b398b1423aa4d988988706ff3633dd1f3d
```

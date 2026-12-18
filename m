From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediawiki: 1.46.3 -> 1.46.5
Date: Fri, 18 Dec 2026 21:16:53 +0000
Message-ID: <603978.c7853590496@nixpkgs.nixlore.dev>
In-Reply-To: <603978@nixpkgs.nixlore.dev>
References: <603978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603978#issuecomment-7853590496
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-603978-to-release-26.05 origin/release-26.05
cd .worktree/backport-603978-to-release-26.05
git switch --create backport-603978-to-release-26.05
git cherry-pick -x 5c341d8faa25f206d14cf63ca6111cd6d7dae062
```

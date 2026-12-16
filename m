From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] extra-container: 1.0.1 -> 1.1.0 (security fix)
Date: Wed, 16 Dec 2026 14:09:52 +0000
Message-ID: <602624.c7773505813@nixpkgs.nixlore.dev>
In-Reply-To: <602624@nixpkgs.nixlore.dev>
References: <602624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602624#issuecomment-7773505813
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-602624-to-release-26.11 origin/release-26.11
cd .worktree/backport-602624-to-release-26.11
git switch --create backport-602624-to-release-26.11
git cherry-pick -x b99f7f3232d74322be607d6115d96677d0b3a897
```

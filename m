From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl88x2bu: 0-unstable-2026-12-04 -> 0-unstable-2026-12-31
Date: Fri, 01 Jan 2027 22:42:24 +0000
Message-ID: <610084.c8292732951@nixpkgs.nixlore.dev>
In-Reply-To: <610084@nixpkgs.nixlore.dev>
References: <610084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610084#issuecomment-8292732951
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-610084-to-release-26.11 origin/release-26.11
cd .worktree/backport-610084-to-release-26.11
git switch --create backport-610084-to-release-26.11
git cherry-pick -x fdac41bbb3aef36b0c041726da4c6bc772fd6790
```

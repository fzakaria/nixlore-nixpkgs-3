From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: 1.28.0 -> 1.28.1
Date: Mon, 21 Dec 2026 07:39:59 +0000
Message-ID: <604742.c7905189322@nixpkgs.nixlore.dev>
In-Reply-To: <604742@nixpkgs.nixlore.dev>
References: <604742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604742#issuecomment-7905189322
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-604742-to-release-26.05 origin/release-26.05
cd .worktree/backport-604742-to-release-26.05
git switch --create backport-604742-to-release-26.05
git cherry-pick -x 5c7637a5993e5a67d5d31bdcf801c1b2ec6e7c44
```

From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exim: 4.100.3 -> 4.100.4
Date: Tue, 29 Dec 2026 15:41:03 +0000
Message-ID: <608775.c8190869145@nixpkgs.nixlore.dev>
In-Reply-To: <608775@nixpkgs.nixlore.dev>
References: <608775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608775#issuecomment-8190869145
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-608775-to-release-26.11 origin/release-26.11
cd .worktree/backport-608775-to-release-26.11
git switch --create backport-608775-to-release-26.11
git cherry-pick -x 60e778526c757c1db70aa923d3cb1fb616bf9e88
```

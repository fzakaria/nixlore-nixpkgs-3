From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victorialogs: 1.55.0 -> 1.56.0
Date: Tue, 15 Dec 2026 14:42:51 +0000
Message-ID: <602413.c7738732751@nixpkgs.nixlore.dev>
In-Reply-To: <602413@nixpkgs.nixlore.dev>
References: <602413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602413#issuecomment-7738732751
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-602413-to-release-26.11 origin/release-26.11
cd .worktree/backport-602413-to-release-26.11
git switch --create backport-602413-to-release-26.11
git cherry-pick -x e2e06e56ccbf49b85fda920e9db558b78e2caed0
```

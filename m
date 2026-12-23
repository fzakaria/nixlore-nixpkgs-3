From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] node-core-utils: 7.8.0 -> 7.9.0
Date: Wed, 23 Dec 2026 10:19:07 +0000
Message-ID: <596285.c7988762617@nixpkgs.nixlore.dev>
In-Reply-To: <596285@nixpkgs.nixlore.dev>
References: <596285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596285#issuecomment-7988762617
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-596285-to-release-26.11 origin/release-26.11
cd .worktree/backport-596285-to-release-26.11
git switch --create backport-596285-to-release-26.11
git cherry-pick -x 2b52f6e2c649396633d862e28561d573d57e4038
```

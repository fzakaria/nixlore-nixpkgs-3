From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_26: 26.15.0 -> 26.15.1
Date: Thu, 17 Dec 2026 14:09:28 +0000
Message-ID: <603772.c7808605809@nixpkgs.nixlore.dev>
In-Reply-To: <603772@nixpkgs.nixlore.dev>
References: <603772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603772#issuecomment-7808605809
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-603772-to-release-26.05 origin/release-26.05
cd .worktree/backport-603772-to-release-26.05
git switch --create backport-603772-to-release-26.05
git cherry-pick -x 611f667e3964bf6fb3bd7f1e7e92051155cbb303
```

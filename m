From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haproxy: 3.5.1 -> 3.5.2
Date: Wed, 23 Dec 2026 23:25:01 +0000
Message-ID: <606684.c8012872662@nixpkgs.nixlore.dev>
In-Reply-To: <606684@nixpkgs.nixlore.dev>
References: <606684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606684#issuecomment-8012872662
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-606684-to-release-26.05 origin/release-26.05
cd .worktree/backport-606684-to-release-26.05
git switch --create backport-606684-to-release-26.05
git cherry-pick -x e55014fa075a0e8551aeafcd2d8f14fe14966a5b
```

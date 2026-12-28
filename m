From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.106.5 -> 1.106.6
Date: Mon, 28 Dec 2026 23:39:57 +0000
Message-ID: <603502.c8168031906@nixpkgs.nixlore.dev>
In-Reply-To: <603502@nixpkgs.nixlore.dev>
References: <603502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603502#issuecomment-8168031906
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-603502-to-release-26.11 origin/release-26.11
cd .worktree/backport-603502-to-release-26.11
git switch --create backport-603502-to-release-26.11
git cherry-pick -x c91df5903ea60e10a9b8332aaf7b40c2a836770b
```

From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] evince: 48.4 -> 48.6, enable tests
Date: Fri, 18 Dec 2026 15:12:19 +0000
Message-ID: <603935.c7844514361@nixpkgs.nixlore.dev>
In-Reply-To: <603935@nixpkgs.nixlore.dev>
References: <603935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603935#issuecomment-7844514361
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-603935-to-release-26.05 origin/release-26.05
cd .worktree/backport-603935-to-release-26.05
git switch --create backport-603935-to-release-26.05
git cherry-pick -x 2e6ad99e3e730d52088c9822a525460bff70cf88 a3d6b81c37354bf8bf448fc17b90105fd582f5aa 9de681cd204d4494f91379df06ea1fc1e2136f11
```

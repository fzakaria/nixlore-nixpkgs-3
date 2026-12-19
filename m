From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cogfly: 1.2.5 -> 1.3.1
Date: Sat, 19 Dec 2026 16:34:13 +0000
Message-ID: <604671.c7870656345@nixpkgs.nixlore.dev>
In-Reply-To: <604671@nixpkgs.nixlore.dev>
References: <604671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604671#issuecomment-7870656345
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-604671-to-release-26.05 origin/release-26.05
cd .worktree/backport-604671-to-release-26.05
git switch --create backport-604671-to-release-26.05
git cherry-pick -x b1e4ef941b9d589c3038d807ffda6d74c6a30ff6
```

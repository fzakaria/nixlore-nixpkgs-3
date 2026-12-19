From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nspr: fix darwin build
Date: Sat, 19 Dec 2026 10:03:29 +0000
Message-ID: <604540.c7865081575@nixpkgs.nixlore.dev>
In-Reply-To: <604540@nixpkgs.nixlore.dev>
References: <604540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604540#issuecomment-7865081575
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.11
git worktree add -d .worktree/backport-604540-to-staging-26.11 origin/staging-26.11
cd .worktree/backport-604540-to-staging-26.11
git switch --create backport-604540-to-staging-26.11
git cherry-pick -x 49644c1ff1748e7a216f2cafc7292a1ff902c254
```

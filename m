From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt{5,6}.qtbase: fix certificate check for IPv6 addresses
Date: Thu, 31 Dec 2026 18:21:59 +0000
Message-ID: <609911.c8262122803@nixpkgs.nixlore.dev>
In-Reply-To: <609911@nixpkgs.nixlore.dev>
References: <609911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609911#issuecomment-8262122803
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.11
git worktree add -d .worktree/backport-609911-to-staging-26.11 origin/staging-26.11
cd .worktree/backport-609911-to-staging-26.11
git switch --create backport-609911-to-staging-26.11
git cherry-pick -x 2a324e4539c174ad3f2491ce72bb23cc5e393990 9071355b6f0f34a55c888106d9d489f482316966
```

From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: 9.12.5-rc4 -> 9.12.5
Date: Mon, 14 Dec 2026 14:16:20 +0000
Message-ID: <602258.c7701919683@nixpkgs.nixlore.dev>
In-Reply-To: <602258@nixpkgs.nixlore.dev>
References: <602258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602258#issuecomment-7701919683
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.11
git worktree add -d .worktree/backport-602258-to-staging-26.11 origin/staging-26.11
cd .worktree/backport-602258-to-staging-26.11
git switch --create backport-602258-to-staging-26.11
git cherry-pick -x d3fc38fc42c2070076b73f17123a0fd900484634
```

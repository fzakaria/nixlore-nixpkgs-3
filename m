From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.httpx2: 2.18.1 -> 2.18.3
Date: Sun, 27 Dec 2026 19:15:23 +0000
Message-ID: <607487.c8128341353@nixpkgs.nixlore.dev>
In-Reply-To: <607487@nixpkgs.nixlore.dev>
References: <607487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607487#issuecomment-8128341353
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.11
git worktree add -d .worktree/backport-607487-to-staging-26.11 origin/staging-26.11
cd .worktree/backport-607487-to-staging-26.11
git switch --create backport-607487-to-staging-26.11
git cherry-pick -x f450402f6b10bfef743dbbdef5e84a2890abefcd 663b44697849b2841def5afb24210b99990e49ff 9b54df587a54a29090a6f86d587f404d96017c9c
```

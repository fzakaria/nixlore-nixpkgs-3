From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia-chameleon-gnupg: 0.13.1 -> 0.13.2
Date: Sun, 27 Dec 2026 03:01:46 +0000
Message-ID: <607479.c8110385837@nixpkgs.nixlore.dev>
In-Reply-To: <607479@nixpkgs.nixlore.dev>
References: <607479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607479#issuecomment-8110385837
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-607479-to-release-26.11 origin/release-26.11
cd .worktree/backport-607479-to-release-26.11
git switch --create backport-607479-to-release-26.11
git cherry-pick -x 488b330ce10282d2662d21cfacf3d01dbf704f88
```

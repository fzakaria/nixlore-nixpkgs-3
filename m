From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jwcrypto: 1.6.1 -> 1.6.4
Date: Wed, 30 Dec 2026 06:22:12 +0000
Message-ID: <596201.c8212188079@nixpkgs.nixlore.dev>
In-Reply-To: <596201@nixpkgs.nixlore.dev>
References: <596201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596201#issuecomment-8212188079
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-596201-to-release-26.05 origin/release-26.05
cd .worktree/backport-596201-to-release-26.05
git switch --create backport-596201-to-release-26.05
git cherry-pick -x 2aa97e28ce05cdfcc50bb0c1e435b51ac4fad054
```

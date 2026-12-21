From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Millennium: 3.7.0 -> 3.8.0, more reproducibility for typescript-deps
Date: Mon, 21 Dec 2026 18:13:20 +0000
Message-ID: <605340.c7921999227@nixpkgs.nixlore.dev>
In-Reply-To: <605340@nixpkgs.nixlore.dev>
References: <605340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605340#issuecomment-7921999227
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221181320.a0daMJaWYdWsGgRIdkZGz62toDlJLeDQU0-QIXpr0vQ@z>

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-605340-to-release-26.11 origin/release-26.11
cd .worktree/backport-605340-to-release-26.11
git switch --create backport-605340-to-release-26.11
git cherry-pick -x 4ebff3ed283355c3a762dd0d730984806bc9f0cc 01a56abed88b84fd5f147d8f9f2f5a88fedd73be
```

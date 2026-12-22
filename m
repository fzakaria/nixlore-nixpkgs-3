From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.altcha: 2.5.0 -> 2.6.0
Date: Tue, 22 Dec 2026 14:19:12 +0000
Message-ID: <605782.c7954376452@nixpkgs.nixlore.dev>
In-Reply-To: <605782@nixpkgs.nixlore.dev>
References: <605782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605782#issuecomment-7954376452
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-605782-to-release-26.11 origin/release-26.11
cd .worktree/backport-605782-to-release-26.11
git switch --create backport-605782-to-release-26.11
git cherry-pick -x a34992a42b70a39c3da7f318b37d16fe0d71f929 e64c447e0ddfafd85a174833c45b1bbf62caef91
```

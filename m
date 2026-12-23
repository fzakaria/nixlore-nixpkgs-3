From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome-unwrapped: 0.65.0 -> 0.66.0
Date: Wed, 23 Dec 2026 14:12:06 +0000
Message-ID: <606195.c7995757220@nixpkgs.nixlore.dev>
In-Reply-To: <606195@nixpkgs.nixlore.dev>
References: <606195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606195#issuecomment-7995757220
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-606195-to-release-26.11 origin/release-26.11
cd .worktree/backport-606195-to-release-26.11
git switch --create backport-606195-to-release-26.11
git cherry-pick -x 5dc124776e6ae1ddc3c308e1da7f13788471fb28
```

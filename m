From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpunit: 13.5.1 -> 13.5.4
Date: Sat, 26 Dec 2026 14:20:05 +0000
Message-ID: <605484.c8095179167@nixpkgs.nixlore.dev>
In-Reply-To: <605484@nixpkgs.nixlore.dev>
References: <605484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605484#issuecomment-8095179167
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-605484-to-release-26.11 origin/release-26.11
cd .worktree/backport-605484-to-release-26.11
git switch --create backport-605484-to-release-26.11
git cherry-pick -x 2842136dd5c70e82bbc8257aa26f5f77ccaf95be
```

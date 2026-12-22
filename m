From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.urllib3-future: 2.25.911 -> 2.25.912
Date: Tue, 22 Dec 2026 04:15:14 +0000
Message-ID: <605798.c7936773047@nixpkgs.nixlore.dev>
In-Reply-To: <605798@nixpkgs.nixlore.dev>
References: <605798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605798#issuecomment-7936773047
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-605798-to-release-26.05 origin/release-26.05
cd .worktree/backport-605798-to-release-26.05
git switch --create backport-605798-to-release-26.05
git cherry-pick -x 9ebe3d222105ef257b531da24101ef6889c548a4
```

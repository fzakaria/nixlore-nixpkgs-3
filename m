From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pillow-heif: 1.8.1 -> 1.9.0
Date: Sun, 20 Dec 2026 19:25:52 +0000
Message-ID: <592942.c7893033662@nixpkgs.nixlore.dev>
In-Reply-To: <592942@nixpkgs.nixlore.dev>
References: <592942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592942#issuecomment-7893033662
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-592942-to-release-26.05 origin/release-26.05
cd .worktree/backport-592942-to-release-26.05
git switch --create backport-592942-to-release-26.05
git cherry-pick -x 0565829f3628b8072daa05f7479276f89c17f03f
```

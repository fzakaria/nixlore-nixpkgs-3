From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-cli: 0.14.10 -> 0.14.11
Date: Wed, 16 Dec 2026 18:52:22 +0000
Message-ID: <602835.c7782039625@nixpkgs.nixlore.dev>
In-Reply-To: <602835@nixpkgs.nixlore.dev>
References: <602835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602835#issuecomment-7782039625
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-602835-to-release-26.05 origin/release-26.05
cd .worktree/backport-602835-to-release-26.05
git switch --create backport-602835-to-release-26.05
git cherry-pick -x e367bd8d0bf2e53c109149b2180bc90887e8c5e5
```

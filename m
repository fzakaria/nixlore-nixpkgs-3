From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdp: 1.0.17 -> 1.0.18
Date: Sat, 26 Jul 2025 15:16:48 +0000
Message-ID: <428576.c3122036075@nixpkgs.nixlore.dev>
In-Reply-To: <428576@nixpkgs.nixlore.dev>
References: <428576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428576#issuecomment-3122036075
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-428576-to-release-25.05 origin/release-25.05
cd .worktree/backport-428576-to-release-25.05
git switch --create backport-428576-to-release-25.05
git cherry-pick -x f7226276914392ab86d8b2e408f77b76626ca10f
```

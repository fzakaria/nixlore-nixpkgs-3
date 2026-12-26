From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdm: 2.29.8 -> 2.30.0
Date: Sat, 26 Dec 2026 03:40:08 +0000
Message-ID: <606690.c8083703070@nixpkgs.nixlore.dev>
In-Reply-To: <606690@nixpkgs.nixlore.dev>
References: <606690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606690#issuecomment-8083703070
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-606690-to-release-26.05 origin/release-26.05
cd .worktree/backport-606690-to-release-26.05
git switch --create backport-606690-to-release-26.05
git cherry-pick -x 605fcbafe9b73ade8fe818dc8c4ddf47bb1733ad
```

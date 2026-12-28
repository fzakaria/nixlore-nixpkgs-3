From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rare: 1.12.0.237 -> 1.12.0.247
Date: Mon, 28 Dec 2026 14:06:05 +0000
Message-ID: <608482.c8152882506@nixpkgs.nixlore.dev>
In-Reply-To: <608482@nixpkgs.nixlore.dev>
References: <608482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608482#issuecomment-8152882506
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-608482-to-release-26.05 origin/release-26.05
cd .worktree/backport-608482-to-release-26.05
git switch --create backport-608482-to-release-26.05
git cherry-pick -x c4e7207a3aa0202ebd9dea512b28fc2c4619e48e
```

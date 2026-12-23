From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc.passthru.tests.withCheck: Fix C++ tests on non-minimal-bootstrap systems
Date: Wed, 23 Dec 2026 13:24:41 +0000
Message-ID: <603914.c7994261485@nixpkgs.nixlore.dev>
In-Reply-To: <603914@nixpkgs.nixlore.dev>
References: <603914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603914#issuecomment-7994261485
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-603914-to-release-26.11 origin/release-26.11
cd .worktree/backport-603914-to-release-26.11
git switch --create backport-603914-to-release-26.11
git cherry-pick -x 69881bc179076973192b0419af90f568f556d23f 2427de7fa4aba6fab4bd8653be0c23c31dc972bf
```

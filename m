From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: 9.0.2 -> 9.1
Date: Wed, 23 Dec 2026 08:05:44 +0000
Message-ID: <590840.c7984853946@nixpkgs.nixlore.dev>
In-Reply-To: <590840@nixpkgs.nixlore.dev>
References: <590840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590840#issuecomment-7984853946
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.11
git worktree add -d .worktree/backport-590840-to-staging-26.11 origin/staging-26.11
cd .worktree/backport-590840-to-staging-26.11
git switch --create backport-590840-to-staging-26.11
git cherry-pick -x 546262740d281d4d44d6c82965fedda521de8c83
```

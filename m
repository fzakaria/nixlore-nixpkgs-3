From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphviz: 16.1.2 -> 16.1.3
Date: Sun, 20 Dec 2026 09:58:28 +0000
Message-ID: <604838.c7884608418@nixpkgs.nixlore.dev>
In-Reply-To: <604838@nixpkgs.nixlore.dev>
References: <604838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604838#issuecomment-7884608418
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.11
git worktree add -d .worktree/backport-604838-to-staging-26.11 origin/staging-26.11
cd .worktree/backport-604838-to-staging-26.11
git switch --create backport-604838-to-staging-26.11
git cherry-pick -x 47270f389a17a88826205b749a55b882bf541a58
```

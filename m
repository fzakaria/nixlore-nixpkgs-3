From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dms: 1.9.0 -> 1.9.1
Date: Sat, 19 Dec 2026 05:59:43 +0000
Message-ID: <599701.c7861975694@nixpkgs.nixlore.dev>
In-Reply-To: <599701@nixpkgs.nixlore.dev>
References: <599701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599701#issuecomment-7861975694
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-599701-to-release-26.11 origin/release-26.11
cd .worktree/backport-599701-to-release-26.11
git switch --create backport-599701-to-release-26.11
git cherry-pick -x 59c0e04f1b34bfa46f60d6a0b9cdca68105e55c8
```

From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frankenphp: 1.14.2 -> 1.14.3
Date: Wed, 30 Dec 2026 12:28:38 +0000
Message-ID: <609330.c8220863304@nixpkgs.nixlore.dev>
In-Reply-To: <609330@nixpkgs.nixlore.dev>
References: <609330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609330#issuecomment-8220863304
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-609330-to-release-26.11 origin/release-26.11
cd .worktree/backport-609330-to-release-26.11
git switch --create backport-609330-to-release-26.11
git cherry-pick -x ac8957519ddd9305a615128acd7d9ca500e42656
```

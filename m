From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: remove auntie
Date: Mon, 14 Dec 2026 22:32:05 +0000
Message-ID: <598841.c7716113111@nixpkgs.nixlore.dev>
In-Reply-To: <598841@nixpkgs.nixlore.dev>
References: <598841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598841#issuecomment-7716113111
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-598841-to-release-26.11 origin/release-26.11
cd .worktree/backport-598841-to-release-26.11
git switch --create backport-598841-to-release-26.11
git cherry-pick -x ed7cb514cf217c029afb4cb28d50a488228db35b
```

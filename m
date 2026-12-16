From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb_1011: 10.11.19 -> 10.11.20, mariadb_114: 11.4.13 -> 11.4.14, mariadb_118: 11.8.9 -> 11.8.10
Date: Wed, 16 Dec 2026 16:33:16 +0000
Message-ID: <598367.c7778098372@nixpkgs.nixlore.dev>
In-Reply-To: <598367@nixpkgs.nixlore.dev>
References: <598367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598367#issuecomment-7778098372
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-598367-to-release-26.05 origin/release-26.05
cd .worktree/backport-598367-to-release-26.05
git switch --create backport-598367-to-release-26.05
git cherry-pick -x 4f2a28736500cf5e725b893a30e71a895744dce4
```

From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iets: 0.4.1 -> 0.5.0
Date: Wed, 23 Dec 2026 23:28:38 +0000
Message-ID: <606686.c8012972617@nixpkgs.nixlore.dev>
In-Reply-To: <606686@nixpkgs.nixlore.dev>
References: <606686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606686#issuecomment-8012972617
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-606686-to-release-26.11 origin/release-26.11
cd .worktree/backport-606686-to-release-26.11
git switch --create backport-606686-to-release-26.11
git cherry-pick -x dc7480743f24f9edea783d90790f4622872597fa
```

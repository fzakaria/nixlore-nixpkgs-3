From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sccache: 0.21.0 -> 0.23.0
Date: Sat, 26 Dec 2026 16:05:11 +0000
Message-ID: <607139.c8097324093@nixpkgs.nixlore.dev>
In-Reply-To: <607139@nixpkgs.nixlore.dev>
References: <607139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607139#issuecomment-8097324093
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-607139-to-release-26.11 origin/release-26.11
cd .worktree/backport-607139-to-release-26.11
git switch --create backport-607139-to-release-26.11
git cherry-pick -x db4b9b526c13ecaed0d03c0f419c4632e96e9ac5
```

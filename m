From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitbeaker-cli: 44.1.10 -> 44.2.1
Date: Sun, 27 Dec 2026 23:09:51 +0000
Message-ID: <607934.c8132832375@nixpkgs.nixlore.dev>
In-Reply-To: <607934@nixpkgs.nixlore.dev>
References: <607934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607934#issuecomment-8132832375
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-607934-to-release-26.11 origin/release-26.11
cd .worktree/backport-607934-to-release-26.11
git switch --create backport-607934-to-release-26.11
git cherry-pick -x e2275fbd813e354f8dae6636baa328e97e92538e
```

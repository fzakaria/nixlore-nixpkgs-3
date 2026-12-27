From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folia-major: 0.8.4 -> 0.8.6
Date: Sun, 27 Dec 2026 17:10:37 +0000
Message-ID: <607733.c8125865180@nixpkgs.nixlore.dev>
In-Reply-To: <607733@nixpkgs.nixlore.dev>
References: <607733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607733#issuecomment-8125865180
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-607733-to-release-26.11 origin/release-26.11
cd .worktree/backport-607733-to-release-26.11
git switch --create backport-607733-to-release-26.11
git cherry-pick -x 2cfbda7ea37ca3fc1c0f032a371c8f1091229fb4
```

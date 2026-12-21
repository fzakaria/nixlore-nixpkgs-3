From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audiobookshelf: 2.39.0 -> 3.0.0
Date: Mon, 21 Dec 2026 16:39:37 +0000
Message-ID: <605242.c7919371447@nixpkgs.nixlore.dev>
In-Reply-To: <605242@nixpkgs.nixlore.dev>
References: <605242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605242#issuecomment-7919371447
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-605242-to-release-26.11 origin/release-26.11
cd .worktree/backport-605242-to-release-26.11
git switch --create backport-605242-to-release-26.11
git cherry-pick -x 70346ed513ac1bdf9ae774d5e4cb1c6deba52c29
```

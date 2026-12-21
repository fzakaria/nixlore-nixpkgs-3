From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grimmory: 3.6.0 -> 3.7.0
Date: Mon, 21 Dec 2026 17:46:57 +0000
Message-ID: <605621.c7921292594@nixpkgs.nixlore.dev>
In-Reply-To: <605621@nixpkgs.nixlore.dev>
References: <605621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605621#issuecomment-7921292594
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-605621-to-release-26.11 origin/release-26.11
cd .worktree/backport-605621-to-release-26.11
git switch --create backport-605621-to-release-26.11
git cherry-pick -x 7a13721f0f876c266fa422b422cd5fc87ca5c4ae
```

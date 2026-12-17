From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: 5.0.2 -> 5.0.3
Date: Thu, 17 Dec 2026 21:37:19 +0000
Message-ID: <603849.c7821829826@nixpkgs.nixlore.dev>
In-Reply-To: <603849@nixpkgs.nixlore.dev>
References: <603849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603849#issuecomment-7821829826
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-603849-to-release-26.11 origin/release-26.11
cd .worktree/backport-603849-to-release-26.11
git switch --create backport-603849-to-release-26.11
git cherry-pick -x 44d2545ce8ae48f4b673bb1830a006bd3ae111f6
```

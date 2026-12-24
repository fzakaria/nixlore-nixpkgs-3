From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odhcpd: 0-unstable-2026-12-06 -> 0-unstable-2026-12-20
Date: Thu, 24 Dec 2026 04:08:38 +0000
Message-ID: <606559.c8020026859@nixpkgs.nixlore.dev>
In-Reply-To: <606559@nixpkgs.nixlore.dev>
References: <606559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606559#issuecomment-8020026859
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-606559-to-release-26.11 origin/release-26.11
cd .worktree/backport-606559-to-release-26.11
git switch --create backport-606559-to-release-26.11
git cherry-pick -x 9bcffc026ec454a2f8c656623333f22ea18955be
```

From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dropbear: 2026.91 -> 2026.92; dropbear: new maintainer
Date: Thu, 17 Dec 2026 16:51:32 +0000
Message-ID: <539382.c7813487588@nixpkgs.nixlore.dev>
In-Reply-To: <539382@nixpkgs.nixlore.dev>
References: <539382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539382#issuecomment-7813487588
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-539382-to-release-26.11 origin/release-26.11
cd .worktree/backport-539382-to-release-26.11
git switch --create backport-539382-to-release-26.11
git cherry-pick -x e679aa51d59165113754d5658673cead14efc6a8 f3eb3e922bd37dd2b71bdc9fc6bc9dbf99c34885
```

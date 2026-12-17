From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qpdf: 12.4.2 -> 12.4.3
Date: Thu, 17 Dec 2026 23:24:15 +0000
Message-ID: <598094.c7824443089@nixpkgs.nixlore.dev>
In-Reply-To: <598094@nixpkgs.nixlore.dev>
References: <598094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598094#issuecomment-7824443089
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-598094-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-598094-to-staging-26.05
git switch --create backport-598094-to-staging-26.05
git cherry-pick -x d3d6978ee32d26c65fb157b3f14f89d7f421c5d3 11f5abee5ee11211757f12d8b911c2ae8361af12
```

From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpdf: 12.4.3 -> 12.4.4
Date: Sat, 26 Dec 2026 20:24:19 +0000
Message-ID: <607392.c8102466339@nixpkgs.nixlore.dev>
In-Reply-To: <607392@nixpkgs.nixlore.dev>
References: <607392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607392#issuecomment-8102466339
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-607392-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-607392-to-staging-26.05
git switch --create backport-607392-to-staging-26.05
git cherry-pick -x 63ca2faeaa6b9ba3f88b4aec9a8f0a23670375b4
```

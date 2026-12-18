From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srtp: 2.8.1 -> 2.8.2
Date: Fri, 18 Dec 2026 06:42:11 +0000
Message-ID: <589637.c7832620811@nixpkgs.nixlore.dev>
In-Reply-To: <589637@nixpkgs.nixlore.dev>
References: <589637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589637#issuecomment-7832620811
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.11
git worktree add -d .worktree/backport-589637-to-staging-26.11 origin/staging-26.11
cd .worktree/backport-589637-to-staging-26.11
git switch --create backport-589637-to-staging-26.11
git cherry-pick -x 7118594e62aa728974ba1bb72e59e7f2f512c18a
```

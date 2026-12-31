From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lz4: 1.11.1 -> 1.12.0
Date: Thu, 31 Dec 2026 18:14:03 +0000
Message-ID: <609735.c8261951759@nixpkgs.nixlore.dev>
In-Reply-To: <609735@nixpkgs.nixlore.dev>
References: <609735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609735#issuecomment-8261951759
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.11
git worktree add -d .worktree/backport-609735-to-staging-26.11 origin/staging-26.11
cd .worktree/backport-609735-to-staging-26.11
git switch --create backport-609735-to-staging-26.11
git cherry-pick -x eaf03daa35e4f9ccba25bbc89924800eb00a7b0d
```

From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tornado: 6.6.1 -> 6.6.2
Date: Thu, 31 Dec 2026 17:01:25 +0000
Message-ID: <609261.c8260337982@nixpkgs.nixlore.dev>
In-Reply-To: <609261@nixpkgs.nixlore.dev>
References: <609261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609261#issuecomment-8260337982
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.11
git worktree add -d .worktree/backport-609261-to-staging-26.11 origin/staging-26.11
cd .worktree/backport-609261-to-staging-26.11
git switch --create backport-609261-to-staging-26.11
git cherry-pick -x ed3bc9a2da2656199267a689086df460fbb63b27
```

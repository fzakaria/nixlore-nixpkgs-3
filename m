From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rhash: 1.4.6 -> 1.4.7
Date: Wed, 16 Dec 2026 21:15:35 +0000
Message-ID: <602530.c7786034397@nixpkgs.nixlore.dev>
In-Reply-To: <602530@nixpkgs.nixlore.dev>
References: <602530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602530#issuecomment-7786034397
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-602530-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-602530-to-staging-26.05
git switch --create backport-602530-to-staging-26.05
git cherry-pick -x 847ad949f16002f9ba021b7fde3aeaf92f882010
```

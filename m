From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.certbot: 5.10.0 -> 5.12.0
Date: Tue, 15 Dec 2026 23:22:38 +0000
Message-ID: <602991.c7753198797@nixpkgs.nixlore.dev>
In-Reply-To: <602991@nixpkgs.nixlore.dev>
References: <602991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602991#issuecomment-7753198797
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-602991-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-602991-to-staging-26.05
git switch --create backport-602991-to-staging-26.05
git cherry-pick -x 013d26fc58ec7baec76edb3c0dcd6dac77e79773 2faf1a9dd83921475372407ed0a04ec9df4d32ff
```

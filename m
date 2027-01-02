From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libjpeg_turbo: 3.2.1 -> 3.2.2, use system zlib
Date: Sat, 02 Jan 2027 06:36:14 +0000
Message-ID: <610022.c8300948291@nixpkgs.nixlore.dev>
In-Reply-To: <610022@nixpkgs.nixlore.dev>
References: <610022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610022#issuecomment-8300948291
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.11
git worktree add -d .worktree/backport-610022-to-staging-26.11 origin/staging-26.11
cd .worktree/backport-610022-to-staging-26.11
git switch --create backport-610022-to-staging-26.11
git cherry-pick -x e1eefa5f1397c99ce76fc31858e6e4646450b06a 0cfa26f050aa2e51cf3a0985a76ed0e10ccc9a48
```

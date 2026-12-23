From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libslirp: 4.9.8 -> 4.9.9
Date: Wed, 23 Dec 2026 11:22:44 +0000
Message-ID: <606245.c7990636730@nixpkgs.nixlore.dev>
In-Reply-To: <606245@nixpkgs.nixlore.dev>
References: <606245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606245#issuecomment-7990636730
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-nixos-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-nixos-26.05
git worktree add -d .worktree/backport-606245-to-staging-nixos-26.05 origin/staging-nixos-26.05
cd .worktree/backport-606245-to-staging-nixos-26.05
git switch --create backport-606245-to-staging-nixos-26.05
git cherry-pick -x 86ccd296aec23fced450a56b9f077f448bb6d455
```

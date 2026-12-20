From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd_3_7: 3.7.4 -> 3.7.5
Date: Sun, 20 Dec 2026 12:24:23 +0000
Message-ID: <603056.c7886636317@nixpkgs.nixlore.dev>
In-Reply-To: <603056@nixpkgs.nixlore.dev>
References: <603056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603056#issuecomment-7886636317
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-603056-to-release-26.05 origin/release-26.05
cd .worktree/backport-603056-to-release-26.05
git switch --create backport-603056-to-release-26.05
git cherry-pick -x 5a9bf330a1aef17fd32051ed42aa6e3b1ef3ff14
```

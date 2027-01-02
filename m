From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angie: 1.12.6 -> 1.12.8
Date: Sat, 02 Jan 2027 12:29:40 +0000
Message-ID: <603468.c8306847496@nixpkgs.nixlore.dev>
In-Reply-To: <603468@nixpkgs.nixlore.dev>
References: <603468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603468#issuecomment-8306847496
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-603468-to-release-26.11 origin/release-26.11
cd .worktree/backport-603468-to-release-26.11
git switch --create backport-603468-to-release-26.11
git cherry-pick -x 88715ed3988c10e368105f0b09e387f491d8ae9f
```

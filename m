From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: 4.53.292 -> 4.53.304
Date: Thu, 17 Dec 2026 20:07:42 +0000
Message-ID: <603525.c7819242939@nixpkgs.nixlore.dev>
In-Reply-To: <603525@nixpkgs.nixlore.dev>
References: <603525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603525#issuecomment-7819242939
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-603525-to-release-26.11 origin/release-26.11
cd .worktree/backport-603525-to-release-26.11
git switch --create backport-603525-to-release-26.11
git cherry-pick -x cca01e597404ccf727dcb6e6507f7f6e0218a7a9
```

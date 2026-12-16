From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypdf: 7.3.1 -> 7.4.0
Date: Wed, 16 Dec 2026 19:41:21 +0000
Message-ID: <602580.c7783397967@nixpkgs.nixlore.dev>
In-Reply-To: <602580@nixpkgs.nixlore.dev>
References: <602580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602580#issuecomment-7783397967
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-602580-to-release-26.11 origin/release-26.11
cd .worktree/backport-602580-to-release-26.11
git switch --create backport-602580-to-release-26.11
git cherry-pick -x fa209fd1b2d05e92ced9e489a8062931b17e9823
```

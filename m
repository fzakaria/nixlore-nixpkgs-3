From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypdf: 7.4.0 -> 7.4.1
Date: Fri, 18 Dec 2026 20:53:39 +0000
Message-ID: <603972.c7853065641@nixpkgs.nixlore.dev>
In-Reply-To: <603972@nixpkgs.nixlore.dev>
References: <603972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603972#issuecomment-7853065641
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-603972-to-release-26.11 origin/release-26.11
cd .worktree/backport-603972-to-release-26.11
git switch --create backport-603972-to-release-26.11
git cherry-pick -x c3ccc7a649eab1b8b83459e78eb4e4721eb90af8
```

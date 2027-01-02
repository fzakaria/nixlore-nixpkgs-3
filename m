From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bookorbit: 3.13.0 -> 3.14.0
Date: Sat, 02 Jan 2027 14:06:38 +0000
Message-ID: <608683.c8308641965@nixpkgs.nixlore.dev>
In-Reply-To: <608683@nixpkgs.nixlore.dev>
References: <608683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608683#issuecomment-8308641965
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-608683-to-release-26.11 origin/release-26.11
cd .worktree/backport-608683-to-release-26.11
git switch --create backport-608683-to-release-26.11
git cherry-pick -x 73187d3cb9f52cec4506ce506fc3cf5200cc7f42
```

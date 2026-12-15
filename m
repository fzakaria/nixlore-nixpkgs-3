From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] source2viewer-cli: 20.1 -> 21.1
Date: Tue, 15 Dec 2026 23:33:15 +0000
Message-ID: <591225.c7753425582@nixpkgs.nixlore.dev>
In-Reply-To: <591225@nixpkgs.nixlore.dev>
References: <591225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591225#issuecomment-7753425582
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-591225-to-release-26.05 origin/release-26.05
cd .worktree/backport-591225-to-release-26.05
git switch --create backport-591225-to-release-26.05
git cherry-pick -x 0e85d331d87515d84cfdc794082b0cb8d8c2ddfd
```

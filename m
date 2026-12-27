From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadps4: 0.21.0 -> 0.22.0
Date: Sun, 27 Dec 2026 16:00:14 +0000
Message-ID: <606698.c8124443964@nixpkgs.nixlore.dev>
In-Reply-To: <606698@nixpkgs.nixlore.dev>
References: <606698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606698#issuecomment-8124443964
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-606698-to-release-26.11 origin/release-26.11
cd .worktree/backport-606698-to-release-26.11
git switch --create backport-606698-to-release-26.11
git cherry-pick -x 8a197082b526241b4b923834268be73eb491f146 f01620e06ce1249239d9cb74eb5c47dc5d27c6cd
```

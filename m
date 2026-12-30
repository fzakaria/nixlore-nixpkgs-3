From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vim: 9.2.1001 -> 9.2.1164
Date: Wed, 30 Dec 2026 04:51:58 +0000
Message-ID: <563698.c8210349614@nixpkgs.nixlore.dev>
In-Reply-To: <563698@nixpkgs.nixlore.dev>
References: <563698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563698#issuecomment-8210349614
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-563698-to-release-26.05 origin/release-26.05
cd .worktree/backport-563698-to-release-26.05
git switch --create backport-563698-to-release-26.05
git cherry-pick -x 69456d3730af237f10236d426654c9e97da302ce a82681059e8e50ddc71b1e6ab03e10a8bbe4671c afc96c60c041faf921b8e29d63c4fa7dc8601b48 f5c49242d1b615735f4f3fe57b095eb2e269818a 91cb8a314c4710ffe0ce590ea36665816dc64c84 be6ca7fc87ed001ed533b3e2798e4c3e3034c7aa 6799193281791a7fa0b36f313f4e0e8c3d9fa808
```

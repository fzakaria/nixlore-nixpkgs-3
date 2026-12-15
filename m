From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_syncthingtray:_2.1.7_=E2=86=92_2.1.10?=
Date: Tue, 15 Dec 2026 12:58:55 +0000
Message-ID: <601889.c7735734106@nixpkgs.nixlore.dev>
In-Reply-To: <601889@nixpkgs.nixlore.dev>
References: <601889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601889#issuecomment-7735734106
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-601889-to-release-26.11 origin/release-26.11
cd .worktree/backport-601889-to-release-26.11
git switch --create backport-601889-to-release-26.11
git cherry-pick -x 798abd2f9c563d0fbe5ee20041d2047780b21b3c 7d7c9cb742462060baaddfb42029941078b6e043 a8721caf363ee145802e5de188ed5e5e2ff37ebd 4c4848f292804c9e6002f852b133b5f5269dd30d
```

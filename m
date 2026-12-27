From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qbittorrent-api: 2026.11.0 -> 2026.12.1
Date: Sun, 27 Dec 2026 18:43:16 +0000
Message-ID: <607628.c8127712184@nixpkgs.nixlore.dev>
In-Reply-To: <607628@nixpkgs.nixlore.dev>
References: <607628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607628#issuecomment-8127712184
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-607628-to-release-26.11 origin/release-26.11
cd .worktree/backport-607628-to-release-26.11
git switch --create backport-607628-to-release-26.11
git cherry-pick -x 5015a391e35a655453ac550b5c06df700c6fa188
```

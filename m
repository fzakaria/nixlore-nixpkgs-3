From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: 8.3.4191.57 -> 8.3.4191.64
Date: Tue, 22 Dec 2026 22:50:46 +0000
Message-ID: <605935.c7970756912@nixpkgs.nixlore.dev>
In-Reply-To: <605935@nixpkgs.nixlore.dev>
References: <605935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605935#issuecomment-7970756912
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-605935-to-release-26.05 origin/release-26.05
cd .worktree/backport-605935-to-release-26.05
git switch --create backport-605935-to-release-26.05
git cherry-pick -x bc288a859ec3c2c6046dbdd0e0467900ed89a587
```

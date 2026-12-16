From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake-checker: 0.2.15 -> 0.2.16
Date: Wed, 16 Dec 2026 13:18:58 +0000
Message-ID: <600530.c7772072000@nixpkgs.nixlore.dev>
In-Reply-To: <600530@nixpkgs.nixlore.dev>
References: <600530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600530#issuecomment-7772072000
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-600530-to-release-26.05 origin/release-26.05
cd .worktree/backport-600530-to-release-26.05
git switch --create backport-600530-to-release-26.05
git cherry-pick -x f011c7b1ad402f38f1645029273a3d706ac66adb
```

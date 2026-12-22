From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acli: 1.3.42-stable -> 1.3.43-stable
Date: Tue, 22 Dec 2026 02:07:59 +0000
Message-ID: <605802.c7933942964@nixpkgs.nixlore.dev>
In-Reply-To: <605802@nixpkgs.nixlore.dev>
References: <605802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605802#issuecomment-7933942964
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-605802-to-release-26.11 origin/release-26.11
cd .worktree/backport-605802-to-release-26.11
git switch --create backport-605802-to-release-26.11
git cherry-pick -x dd2473eafb864d7c1c7de55d2913f9c04cee2042
```

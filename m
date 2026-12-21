From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbox: 1.4.34 -> 1.4.37
Date: Mon, 21 Dec 2026 14:02:37 +0000
Message-ID: <605246.c7914538542@nixpkgs.nixlore.dev>
In-Reply-To: <605246@nixpkgs.nixlore.dev>
References: <605246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605246#issuecomment-7914538542
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-605246-to-release-26.11 origin/release-26.11
cd .worktree/backport-605246-to-release-26.11
git switch --create backport-605246-to-release-26.11
git cherry-pick -x 7a0b4ba4e022146d83b2aebd7f0f8dc2c7a2ac08
```

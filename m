From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thin-provisioning-tools: 1.3.4 -> 1.3.5
Date: Thu, 24 Dec 2026 21:56:46 +0000
Message-ID: <606319.c8047492046@nixpkgs.nixlore.dev>
In-Reply-To: <606319@nixpkgs.nixlore.dev>
References: <606319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606319#issuecomment-8047492046
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-606319-to-release-26.11 origin/release-26.11
cd .worktree/backport-606319-to-release-26.11
git switch --create backport-606319-to-release-26.11
git cherry-pick -x 123072c6232c1f5b149639517e00374187aa58db
```

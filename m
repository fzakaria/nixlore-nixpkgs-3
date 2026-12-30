From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.turbohtml: 1.17.0 -> 1.18.2
Date: Wed, 30 Dec 2026 04:36:45 +0000
Message-ID: <608334.c8210042614@nixpkgs.nixlore.dev>
In-Reply-To: <608334@nixpkgs.nixlore.dev>
References: <608334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608334#issuecomment-8210042614
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-608334-to-release-26.11 origin/release-26.11
cd .worktree/backport-608334-to-release-26.11
git switch --create backport-608334-to-release-26.11
git cherry-pick -x b6540713fd5311db2a2beb8b8aeff4cba1c6a8fe
```

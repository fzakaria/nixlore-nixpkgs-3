From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minuspod: 2.102.25 -> 2.104.13
Date: Mon, 28 Dec 2026 03:26:58 +0000
Message-ID: <599388.c8137891139@nixpkgs.nixlore.dev>
In-Reply-To: <599388@nixpkgs.nixlore.dev>
References: <599388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599388#issuecomment-8137891139
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-599388-to-release-26.11 origin/release-26.11
cd .worktree/backport-599388-to-release-26.11
git switch --create backport-599388-to-release-26.11
git cherry-pick -x bc30f69a6e0c5c2af2c36a875d45a3783f1d1f71
```

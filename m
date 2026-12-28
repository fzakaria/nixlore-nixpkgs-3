From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librelp: 2.0.0 -> 2.0.1
Date: Mon, 28 Dec 2026 20:29:12 +0000
Message-ID: <608355.c8163353837@nixpkgs.nixlore.dev>
In-Reply-To: <608355@nixpkgs.nixlore.dev>
References: <608355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608355#issuecomment-8163353837
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-608355-to-release-26.11 origin/release-26.11
cd .worktree/backport-608355-to-release-26.11
git switch --create backport-608355-to-release-26.11
git cherry-pick -x a7a57c568ec500c6dafe4776d995cb12c0b0c01f
```

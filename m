From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/discourse: restrict permission of mail-receiver service state directory
Date: Tue, 15 Dec 2026 20:35:00 +0000
Message-ID: <601956.c7748982633@nixpkgs.nixlore.dev>
In-Reply-To: <601956@nixpkgs.nixlore.dev>
References: <601956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601956#issuecomment-7748982633
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-601956-to-release-26.05 origin/release-26.05
cd .worktree/backport-601956-to-release-26.05
git switch --create backport-601956-to-release-26.05
git cherry-pick -x 6cee712aae1988a45ffa2839ed757ab66da8cda7
```

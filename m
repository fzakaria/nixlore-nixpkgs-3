From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openssh: 10.6p2 -> 10.7p2
Date: Tue, 29 Dec 2026 20:04:13 +0000
Message-ID: <608642.c8198250627@nixpkgs.nixlore.dev>
In-Reply-To: <608642@nixpkgs.nixlore.dev>
References: <608642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608642#issuecomment-8198250627
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.11
git worktree add -d .worktree/backport-608642-to-staging-26.11 origin/staging-26.11
cd .worktree/backport-608642-to-staging-26.11
git switch --create backport-608642-to-staging-26.11
git cherry-pick -x 554238323f485e50091da2a9e6a7026566686eb5 90a875e65c4c94983f2734519d08645d00c0a9c0 0f59f166bb4dbd80c68b53ed8ed38cde04396e9c
```

From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clion,rider: 2026.2.* -> 2026.3.2
Date: Wed, 23 Dec 2026 17:25:26 +0000
Message-ID: <605129.c8002075454@nixpkgs.nixlore.dev>
In-Reply-To: <605129@nixpkgs.nixlore.dev>
References: <605129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605129#issuecomment-8002075454
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-605129-to-release-26.05 origin/release-26.05
cd .worktree/backport-605129-to-release-26.05
git switch --create backport-605129-to-release-26.05
git cherry-pick -x c2636c9ad29d4d8a61dff66f9a573fc1768e5b93 f264e1f9cb594b16d4c6a209c3e400891ad1dabf e127004c8072a531651023ca92f719e767de23e9
```

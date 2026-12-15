From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] static-web-server: 2.44.2 -> 2.44.4
Date: Tue, 15 Dec 2026 08:32:09 +0000
Message-ID: <602676.c7728668262@nixpkgs.nixlore.dev>
In-Reply-To: <602676@nixpkgs.nixlore.dev>
References: <602676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602676#issuecomment-7728668262
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-602676-to-release-26.05 origin/release-26.05
cd .worktree/backport-602676-to-release-26.05
git switch --create backport-602676-to-release-26.05
git cherry-pick -x ced8e97e8ff0aa9231b5d63e381dc298125792b5
```

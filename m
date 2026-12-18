From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pango: 1.58.2 -> 1.58.3
Date: Fri, 18 Dec 2026 20:50:48 +0000
Message-ID: <600561.c7852996220@nixpkgs.nixlore.dev>
In-Reply-To: <600561@nixpkgs.nixlore.dev>
References: <600561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600561#issuecomment-7852996220
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.11
git worktree add -d .worktree/backport-600561-to-staging-26.11 origin/staging-26.11
cd .worktree/backport-600561-to-staging-26.11
git switch --create backport-600561-to-staging-26.11
git cherry-pick -x baf6252e624ef04a490913d05aa9534a62778e01
```

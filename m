From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Opencloud updates for 2026-12-18
Date: Sun, 27 Dec 2026 22:23:25 +0000
Message-ID: <604203.c8131957437@nixpkgs.nixlore.dev>
In-Reply-To: <604203@nixpkgs.nixlore.dev>
References: <604203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604203#issuecomment-8131957437
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-604203-to-release-26.11 origin/release-26.11
cd .worktree/backport-604203-to-release-26.11
git switch --create backport-604203-to-release-26.11
git cherry-pick -x 2e18389d79e5196d3db67301577b35499735f0cd a12e086d06cd085bd96f705b519a415c23fc8b23
```

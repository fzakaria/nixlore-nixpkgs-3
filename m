From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dcv: 0.4.0 -> 0.4.1
Date: Sat, 19 Dec 2026 10:19:17 +0000
Message-ID: <604468.c7865283806@nixpkgs.nixlore.dev>
In-Reply-To: <604468@nixpkgs.nixlore.dev>
References: <604468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604468#issuecomment-7865283806
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-604468-to-release-26.05 origin/release-26.05
cd .worktree/backport-604468-to-release-26.05
git switch --create backport-604468-to-release-26.05
git cherry-pick -x 995c8698b5dd8a42c9a7cce8fb10337029d99a5d
```

From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.40.22 -> 0.40.25
Date: Mon, 21 Dec 2026 20:54:13 +0000
Message-ID: <604822.c7926246539@nixpkgs.nixlore.dev>
In-Reply-To: <604822@nixpkgs.nixlore.dev>
References: <604822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604822#issuecomment-7926246539
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-604822-to-release-26.11 origin/release-26.11
cd .worktree/backport-604822-to-release-26.11
git switch --create backport-604822-to-release-26.11
git cherry-pick -x 9b50f132eabb6c7371e590a03490e66a837e833f
```

From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: 1.0.173 -> 1.0.177
Date: Fri, 01 Jan 2027 09:32:04 +0000
Message-ID: <604686.c8278018046@nixpkgs.nixlore.dev>
In-Reply-To: <604686@nixpkgs.nixlore.dev>
References: <604686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604686#issuecomment-8278018046
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-604686-to-release-26.11 origin/release-26.11
cd .worktree/backport-604686-to-release-26.11
git switch --create backport-604686-to-release-26.11
git cherry-pick -x 44d38876ed72f20c92101c63456267e365f9c4ba
```

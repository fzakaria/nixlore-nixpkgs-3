From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypdf: 7.4.1 -> 7.4.2
Date: Sun, 20 Dec 2026 19:39:24 +0000
Message-ID: <604894.c7893236377@nixpkgs.nixlore.dev>
In-Reply-To: <604894@nixpkgs.nixlore.dev>
References: <604894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604894#issuecomment-7893236377
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-604894-to-release-26.11 origin/release-26.11
cd .worktree/backport-604894-to-release-26.11
git switch --create backport-604894-to-release-26.11
git cherry-pick -x 9593aa921b353de4e58c3efe9d1aea2193580df8
```

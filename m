From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sabnzbd: fix GHSA-xjqv-pjjv-q6xg
Date: Sat, 26 Dec 2026 04:39:00 +0000
Message-ID: <606592.c8084710339@nixpkgs.nixlore.dev>
In-Reply-To: <606592@nixpkgs.nixlore.dev>
References: <606592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606592#issuecomment-8084710339
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-606592-to-release-26.11 origin/release-26.11
cd .worktree/backport-606592-to-release-26.11
git switch --create backport-606592-to-release-26.11
git cherry-pick -x b561df24835c0cb1838e39746fb88f870c4426b1
```

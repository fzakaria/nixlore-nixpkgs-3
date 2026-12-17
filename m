From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folia-major: 0.8.2 -> 0.8.4
Date: Thu, 17 Dec 2026 17:30:38 +0000
Message-ID: <602423.c7814696065@nixpkgs.nixlore.dev>
In-Reply-To: <602423@nixpkgs.nixlore.dev>
References: <602423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602423#issuecomment-7814696065
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-602423-to-release-26.11 origin/release-26.11
cd .worktree/backport-602423-to-release-26.11
git switch --create backport-602423-to-release-26.11
git cherry-pick -x 1347f2c4501f07dc65eb1502294c1014375f49d1
```

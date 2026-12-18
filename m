From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperless-ngx: 3.6.1 -> 3.6.2
Date: Fri, 18 Dec 2026 20:28:32 +0000
Message-ID: <604019.c7852467374@nixpkgs.nixlore.dev>
In-Reply-To: <604019@nixpkgs.nixlore.dev>
References: <604019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604019#issuecomment-7852467374
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-604019-to-release-26.11 origin/release-26.11
cd .worktree/backport-604019-to-release-26.11
git switch --create backport-604019-to-release-26.11
git cherry-pick -x 6d868ee48066933b0d127370795005e4a2d32760
```

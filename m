From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: remove zalakain
Date: Mon, 14 Dec 2026 22:31:51 +0000
Message-ID: <598833.c7716107183@nixpkgs.nixlore.dev>
In-Reply-To: <598833@nixpkgs.nixlore.dev>
References: <598833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598833#issuecomment-7716107183
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-598833-to-release-26.05 origin/release-26.05
cd .worktree/backport-598833-to-release-26.05
git switch --create backport-598833-to-release-26.05
git cherry-pick -x 0d72355d75a5896d1ee8d5c4a93e0aea907ff4f5
```

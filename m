From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: rename Plarpoon to plarpoon
Date: Fri, 01 Jan 2027 01:25:50 +0000
Message-ID: <610009.c8270063552@nixpkgs.nixlore.dev>
In-Reply-To: <610009@nixpkgs.nixlore.dev>
References: <610009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610009#issuecomment-8270063552
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-610009-to-release-26.11 origin/release-26.11
cd .worktree/backport-610009-to-release-26.11
git switch --create backport-610009-to-release-26.11
git cherry-pick -x adf8b948f9895f4cdb7ce1950618553bc8d2807a
```

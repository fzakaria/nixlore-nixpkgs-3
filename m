From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koito: add known vulnerability CVE-2026-72591
Date: Mon, 21 Dec 2026 19:55:52 +0000
Message-ID: <602329.c7924655453@nixpkgs.nixlore.dev>
In-Reply-To: <602329@nixpkgs.nixlore.dev>
References: <602329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602329#issuecomment-7924655453
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-602329-to-release-26.05 origin/release-26.05
cd .worktree/backport-602329-to-release-26.05
git switch --create backport-602329-to-release-26.05
git cherry-pick -x b3054452789289fc0da632e7eda0d5958df18b21
```

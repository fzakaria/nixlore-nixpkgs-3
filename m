From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vaultwarden: 1.37.5 -> 1.38.0
Date: Mon, 21 Dec 2026 06:35:45 +0000
Message-ID: <605225.c7903890608@nixpkgs.nixlore.dev>
In-Reply-To: <605225@nixpkgs.nixlore.dev>
References: <605225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605225#issuecomment-7903890608
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-605225-to-release-26.05 origin/release-26.05
cd .worktree/backport-605225-to-release-26.05
git switch --create backport-605225-to-release-26.05
git cherry-pick -x 5794f7332265f3c8c35286c883627a9a96d5182d 089dcadf7e659f8e2ea455522ed518d1d2389726
```

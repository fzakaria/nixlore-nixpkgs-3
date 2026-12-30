From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] n8n: 2.39.6 -> 2.50.20
Date: Wed, 30 Dec 2026 15:09:46 +0000
Message-ID: <607452.c8225194647@nixpkgs.nixlore.dev>
In-Reply-To: <607452@nixpkgs.nixlore.dev>
References: <607452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607452#issuecomment-8225194647
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-607452-to-release-26.11 origin/release-26.11
cd .worktree/backport-607452-to-release-26.11
git switch --create backport-607452-to-release-26.11
git cherry-pick -x fb484f713ff7554a68272723fd79ef4c4d9e8a6b 0bba452ab98630a5990f1f530061bd3bd4ba9cb8
```

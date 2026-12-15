From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-tarpaulin: 0.37.6 -> 0.38.1
Date: Tue, 15 Dec 2026 08:32:20 +0000
Message-ID: <602253.c7728672597@nixpkgs.nixlore.dev>
In-Reply-To: <602253@nixpkgs.nixlore.dev>
References: <602253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602253#issuecomment-7728672597
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-602253-to-release-26.05 origin/release-26.05
cd .worktree/backport-602253-to-release-26.05
git switch --create backport-602253-to-release-26.05
git cherry-pick -x 6f67f15a26a55f4e144a62ed3424824dd010b04e
```

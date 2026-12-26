From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime_48: 48.0.11 -> 48.0.12
Date: Sat, 26 Dec 2026 03:36:48 +0000
Message-ID: <605714.c8083647422@nixpkgs.nixlore.dev>
In-Reply-To: <605714@nixpkgs.nixlore.dev>
References: <605714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605714#issuecomment-8083647422
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-605714-to-release-26.11 origin/release-26.11
cd .worktree/backport-605714-to-release-26.11
git switch --create backport-605714-to-release-26.11
git cherry-pick -x 7380a1387116e995c3265a520f00a56805467e39
```

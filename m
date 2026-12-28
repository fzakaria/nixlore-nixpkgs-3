From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peergos: 1.46.0 -> 1.50.0
Date: Mon, 28 Dec 2026 22:52:14 +0000
Message-ID: <605389.c8166920381@nixpkgs.nixlore.dev>
In-Reply-To: <605389@nixpkgs.nixlore.dev>
References: <605389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605389#issuecomment-8166920381
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-605389-to-release-26.11 origin/release-26.11
cd .worktree/backport-605389-to-release-26.11
git switch --create backport-605389-to-release-26.11
git cherry-pick -x c8381c2559799590208aa49c679d7ef98e7587df fda6c771efe6d43267a6a6e1568981ee3e748c49
```

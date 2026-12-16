From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.urllib3-future: 2.25.910 -> 2.25.911
Date: Wed, 16 Dec 2026 17:01:50 +0000
Message-ID: <603103.c7778930378@nixpkgs.nixlore.dev>
In-Reply-To: <603103@nixpkgs.nixlore.dev>
References: <603103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603103#issuecomment-7778930378
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-603103-to-release-26.11 origin/release-26.11
cd .worktree/backport-603103-to-release-26.11
git switch --create backport-603103-to-release-26.11
git cherry-pick -x f47a4c612c01e62348ff7cc512e8f5ffe4d7edeb
```

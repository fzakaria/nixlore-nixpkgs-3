From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octodns-providers.bind: Fix TLSA record fixture
Date: Tue, 15 Dec 2026 16:27:00 +0000
Message-ID: <601192.c7741937914@nixpkgs.nixlore.dev>
In-Reply-To: <601192@nixpkgs.nixlore.dev>
References: <601192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601192#issuecomment-7741937914
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-601192-to-release-26.05 origin/release-26.05
cd .worktree/backport-601192-to-release-26.05
git switch --create backport-601192-to-release-26.05
git cherry-pick -x 8ab896fa27abf2db234830d23c3f2d892cff4d28
```

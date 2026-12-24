From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clion: 2026.3.2 -> 2026.3.2.1
Date: Thu, 24 Dec 2026 09:39:16 +0000
Message-ID: <606756.c8028460131@nixpkgs.nixlore.dev>
In-Reply-To: <606756@nixpkgs.nixlore.dev>
References: <606756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606756#issuecomment-8028460131
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-606756-to-release-26.11 origin/release-26.11
cd .worktree/backport-606756-to-release-26.11
git switch --create backport-606756-to-release-26.11
git cherry-pick -x 6ef01b409c9b62da7716ab8592585c0390cb1bcd
```

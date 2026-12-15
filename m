From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] necesse-server: 1.4.0-27036130 -> 1.4.0-27112537
Date: Tue, 15 Dec 2026 23:28:59 +0000
Message-ID: <598060.c7753334802@nixpkgs.nixlore.dev>
In-Reply-To: <598060@nixpkgs.nixlore.dev>
References: <598060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598060#issuecomment-7753334802
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-598060-to-release-26.11 origin/release-26.11
cd .worktree/backport-598060-to-release-26.11
git switch --create backport-598060-to-release-26.11
git cherry-pick -x 4a9e4e49374ad3c071e29dc9a7eb683674032f65
```

From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd_3_6: 3.6.17 -> 3.6.18
Date: Sun, 27 Dec 2026 16:20:42 +0000
Message-ID: <608066.c8124860949@nixpkgs.nixlore.dev>
In-Reply-To: <608066@nixpkgs.nixlore.dev>
References: <608066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608066#issuecomment-8124860949
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-608066-to-release-26.05 origin/release-26.05
cd .worktree/backport-608066-to-release-26.05
git switch --create backport-608066-to-release-26.05
git cherry-pick -x 015691faca9290ef7a2d87abeaf1271ec562a550
```

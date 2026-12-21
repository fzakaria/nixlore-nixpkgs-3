From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-pangolin: 1.28.2 -> 1.28.3
Date: Mon, 21 Dec 2026 18:03:25 +0000
Message-ID: <604202.c7921735492@nixpkgs.nixlore.dev>
In-Reply-To: <604202@nixpkgs.nixlore.dev>
References: <604202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604202#issuecomment-7921735492
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-604202-to-release-26.11 origin/release-26.11
cd .worktree/backport-604202-to-release-26.11
git switch --create backport-604202-to-release-26.11
git cherry-pick -x 9d9a89f0ffa0335fd9f0b8b44459336a540ce8c7
```

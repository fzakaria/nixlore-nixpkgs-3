From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd_3_5: 3.5.36 -> 3.5.37
Date: Sun, 20 Dec 2026 12:25:29 +0000
Message-ID: <603234.c7886652015@nixpkgs.nixlore.dev>
In-Reply-To: <603234@nixpkgs.nixlore.dev>
References: <603234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603234#issuecomment-7886652015
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-603234-to-release-26.11 origin/release-26.11
cd .worktree/backport-603234-to-release-26.11
git switch --create backport-603234-to-release-26.11
git cherry-pick -x fe32573e96ba8a46338c660660b5411c324a2e54
```

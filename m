From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pigeons: 0.2.5 -> 0.2.6
Date: Sat, 02 Jan 2027 17:07:30 +0000
Message-ID: <603082.c8312115257@nixpkgs.nixlore.dev>
In-Reply-To: <603082@nixpkgs.nixlore.dev>
References: <603082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603082#issuecomment-8312115257
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-603082-to-release-26.11 origin/release-26.11
cd .worktree/backport-603082-to-release-26.11
git switch --create backport-603082-to-release-26.11
git cherry-pick -x ab0d8f5395ae0d0c6baf2d2f6a48837fc27a6f97
```

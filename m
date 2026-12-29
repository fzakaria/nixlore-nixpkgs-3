From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama-cpu: 0.40.18 -> 0.40.19
Date: Tue, 29 Dec 2026 11:19:13 +0000
Message-ID: <596198.c8183731401@nixpkgs.nixlore.dev>
In-Reply-To: <596198@nixpkgs.nixlore.dev>
References: <596198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596198#issuecomment-8183731401
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-596198-to-release-26.11 origin/release-26.11
cd .worktree/backport-596198-to-release-26.11
git switch --create backport-596198-to-release-26.11
git cherry-pick -x 53c3678c24500c3415ebc39558b92625d2f9c8e4
```

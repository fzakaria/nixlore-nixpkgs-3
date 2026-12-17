From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meilisearch: 1.59.0 -> 1.60.1
Date: Thu, 17 Dec 2026 20:01:40 +0000
Message-ID: <602099.c7819083774@nixpkgs.nixlore.dev>
In-Reply-To: <602099@nixpkgs.nixlore.dev>
References: <602099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602099#issuecomment-7819083774
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-602099-to-release-26.11 origin/release-26.11
cd .worktree/backport-602099-to-release-26.11
git switch --create backport-602099-to-release-26.11
git cherry-pick -x 1c0958ab85b320eaf7ed5123641acb7e1e044a06
```

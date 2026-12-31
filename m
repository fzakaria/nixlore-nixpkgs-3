From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopass: 1.16.1 -> 1.17.3
Date: Thu, 31 Dec 2026 08:15:22 +0000
Message-ID: <566141.c8248569227@nixpkgs.nixlore.dev>
In-Reply-To: <566141@nixpkgs.nixlore.dev>
References: <566141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566141#issuecomment-8248569227
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-566141-to-release-26.11 origin/release-26.11
cd .worktree/backport-566141-to-release-26.11
git switch --create backport-566141-to-release-26.11
git cherry-pick -x 899a095590c6f0420fc3bfd64de79c72003e1f8c
```

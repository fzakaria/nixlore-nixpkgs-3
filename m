From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitlab: 19.5.11 -> 19.6.4
Date: Thu, 31 Dec 2026 07:53:31 +0000
Message-ID: <602647.c8248116912@nixpkgs.nixlore.dev>
In-Reply-To: <602647@nixpkgs.nixlore.dev>
References: <602647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602647#issuecomment-8248116912
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-602647-to-release-26.11 origin/release-26.11
cd .worktree/backport-602647-to-release-26.11
git switch --create backport-602647-to-release-26.11
git cherry-pick -x 6d9be215d69d7cd125ff49d1f67db5d804cd271e 24a802383f4c3886bc53bb10e5f00fe840a79389 7ee67dcddd9e97c36d16ea30efb61e3c5411f03f
```

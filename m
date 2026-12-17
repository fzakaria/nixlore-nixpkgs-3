From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomcat9: 9.0.124 -> 9.0.125
Date: Thu, 17 Dec 2026 08:04:09 +0000
Message-ID: <603430.c7799437936@nixpkgs.nixlore.dev>
In-Reply-To: <603430@nixpkgs.nixlore.dev>
References: <603430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603430#issuecomment-7799437936
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-603430-to-release-26.05 origin/release-26.05
cd .worktree/backport-603430-to-release-26.05
git switch --create backport-603430-to-release-26.05
git cherry-pick -x 3357a1efe3b87c39ca853a63896baf4dd487ff79
```

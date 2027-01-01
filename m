From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icesl: 2.4.1 -> 20261109
Date: Fri, 01 Jan 2027 14:34:47 +0000
Message-ID: <522309.c8283305724@nixpkgs.nixlore.dev>
In-Reply-To: <522309@nixpkgs.nixlore.dev>
References: <522309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522309#issuecomment-8283305724
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-522309-to-release-26.05 origin/release-26.05
cd .worktree/backport-522309-to-release-26.05
git switch --create backport-522309-to-release-26.05
git cherry-pick -x c0b47198f562f848a69e926b35c590b0dfcb4de1
```

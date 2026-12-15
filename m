From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] necesse-server: 1.3.3-24926468 -> 1.4.0-27036130
Date: Tue, 15 Dec 2026 23:31:00 +0000
Message-ID: <596397.c7753377534@nixpkgs.nixlore.dev>
In-Reply-To: <596397@nixpkgs.nixlore.dev>
References: <596397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596397#issuecomment-7753377534
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-596397-to-release-26.05 origin/release-26.05
cd .worktree/backport-596397-to-release-26.05
git switch --create backport-596397-to-release-26.05
git cherry-pick -x a2b53f705cc2732dc0b90dfa86007fcd6242972d
```

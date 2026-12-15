From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluebubbles: 2.1.1 -> 2.1.6
Date: Tue, 15 Dec 2026 11:27:18 +0000
Message-ID: <590129.c7733293030@nixpkgs.nixlore.dev>
In-Reply-To: <590129@nixpkgs.nixlore.dev>
References: <590129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590129#issuecomment-7733293030
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-590129-to-release-26.11 origin/release-26.11
cd .worktree/backport-590129-to-release-26.11
git switch --create backport-590129-to-release-26.11
git cherry-pick -x caa3070a1e170deb9c99a8cf98679157797748a8
```

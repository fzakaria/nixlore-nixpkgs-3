From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dolibarr: 24.0.4 -> 24.0.5
Date: Sat, 02 Jan 2027 07:52:41 +0000
Message-ID: <610459.c8302165269@nixpkgs.nixlore.dev>
In-Reply-To: <610459@nixpkgs.nixlore.dev>
References: <610459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610459#issuecomment-8302165269
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-610459-to-release-26.11 origin/release-26.11
cd .worktree/backport-610459-to-release-26.11
git switch --create backport-610459-to-release-26.11
git cherry-pick -x a7939a74a18b416058d5cccc9c1bcc73facd4737 401032c8e05844e1f1e398464c3a6b8d6e5bb191
```

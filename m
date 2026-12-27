From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] scantpaper: 3.0.11 -> 4.0.5
Date: Sun, 27 Dec 2026 07:47:35 +0000
Message-ID: <588469.c8115176457@nixpkgs.nixlore.dev>
In-Reply-To: <588469@nixpkgs.nixlore.dev>
References: <588469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588469#issuecomment-8115176457
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-588469-to-release-26.11 origin/release-26.11
cd .worktree/backport-588469-to-release-26.11
git switch --create backport-588469-to-release-26.11
git cherry-pick -x 1b33887733e35fe3ab8f8983bd903239ea9b1f4e ba6d40c03f124434cd9920187a8b2a8986110c5a 4226cc62c05116efc9fb1705d3cb8342086ec066 44e68d6a5dd8ce547d7b5d82f1fc2ff0048d2a92 18bbc8fec57a38bdd1a6430b36f85e661f030e1f 8976cd83b9868620a4c20a90adeebee19cfcfdef 593f20a9fb83e9b3699eef9fc83f05239b6f2cba 60ed1b10e1dbf79b863652575c6aac87d5e14491 37e841421f457eabe4bea4123374d41b9cde765d
```

From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fixed deterministicness of fetchgit with leaveDotGit
Date: Sun, 10 Aug 2014 14:28:25 +0000
Message-ID: <3518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3518
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The shebang of .git/hooks depended the git's bash, which made the result
depend of that bash's path.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3518
base-commit: e3363ef5ad8f90e814d7d58ab7cbf4c4116720bf

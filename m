From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] Replace obsolete Haskell code with Haskell NG
Date: Sun, 19 Apr 2015 17:00:59 +0000
Message-ID: <7465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7465
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit removed the old Haskell infrastructure in lieu of the next generation code. See https://github.com/NixOS/nixpkgs/issues/4941 for an overview of existing NG documentation. The posting http://lists.science.uu.nl/pipermail/nix-dev/2015-January/015591.html, in particular, contains helpful instructions on how to migrate.

Test builds will run at http://hydra.nixos.org/jobset/nixpkgs/pr-7465.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7465
base-commit: 90f76ab941deae97725dea2a227dfeebea86ae2b

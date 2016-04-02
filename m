From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Clean-up abc package expressions.
Date: Sat, 02 Apr 2016 15:39:11 +0000
Message-ID: <14397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14397
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change fix an aliased-package security issue (#10851).
- [x] Tested same hashes using `nix-shell -p nox --run "nox-review wip"`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14397
base-commit: e6ccb6aa2ede00fb36a9bdc5c15e9fc3c46e307d

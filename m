From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libyaml: update from 0.1.7 to 0.2.1
Date: Sun, 26 Aug 2018 19:47:01 +0000
Message-ID: <45658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45658
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, this update break the test suite of pythonPackages.pyyaml (version
3.13), which is odd because both packages come from the same upstream authors
and both have been released together. Needs investigation.

Related to https://github.com/NixOS/cabal2nix/issues/372.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45658
base-commit: 3f002f1acaa666a5b90bc3c1d6ea86e44a8d84c8

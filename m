From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.dendropy: fix build
Date: Sun, 16 Sep 2018 15:44:27 +0000
Message-ID: <46745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46745
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fixing another random failure for ZHF #45960. 

Build [failed after update to 4.4.0](https://hydra.nixos.org/job/nixpkgs/trunk/python36Packages.dendropy.x86_64-linux/all) because the tests are incorrectly packaged in the pypi version.
Switch to upstream github repo, fix tests, disable failing test cases.

###### Things done

- [x] built in a sandbox on NixOS.

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46745
base-commit: d499b7d821106964581cbb6eab5354fbdf7a6847

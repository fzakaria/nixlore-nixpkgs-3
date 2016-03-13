From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Expose arguments provided by callPackage on the derivation.
Date: Sun, 13 Mar 2016 15:40:05 +0000
Message-ID: <13890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13890
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This modification is needed by #10851 for introspecting the dependencies of all packages which are using `callPackage` or equivalent functions, which correspond to a large portion of nixpkgs.

Please refer to the `patchUpdatedDependencies` function inside #10851 to see how it is used.

cc @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13890
base-commit: d39b1db400bb2ab79a83964d54eec6535427f078

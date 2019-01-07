From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mingw: use current package set for headers
Date: Mon, 07 Jan 2019 22:17:12 +0000
Message-ID: <53605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53605
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gccCrossStageStatic should not need targetPackages.

Fixes #53587.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/53605
base-commit: 3cfdf8eb239637bdb89c443c60f5e0c9443bbf02

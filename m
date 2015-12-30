From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] Migrate some more packages from builderDefsPackage to stdenv
Date: Wed, 30 Dec 2015 20:20:52 +0000
Message-ID: <12043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12043
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A step in #4210. Note, also needed to do some minor package fixes to resolve unrelated build problems (new upstream URL, e.g.)

Build verified using nox-review against recent nixos unstable.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12043
base-commit: e402a2e670952f70c6f7f626a5d4183bce543585

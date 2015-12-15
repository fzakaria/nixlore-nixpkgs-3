From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] colordiff: add archive URL
Date: Tue, 15 Dec 2015 23:52:08 +0000
Message-ID: <11757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11757
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When a new version of colordiff is released the old tarball is moved to the archive directory. This breaks builds until the derivation is updated to the new version. This commit lets fetchurl know about the archive URL.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11757
base-commit: 0acc32e8369f55e6a6f68c59cd5187d6cac20112

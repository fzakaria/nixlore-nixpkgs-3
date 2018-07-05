From: "Yegor Timoshenko" <yegortimoshenko@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] qdigidoc: 3.12.0.1442 -> 3.13.6
Date: Thu, 05 Jul 2018 12:43:20 +0000
Message-ID: <43068.patch.c47995a4e341@nixpkgs.nixlore.dev>
In-Reply-To: <43068@nixpkgs.nixlore.dev>
References: <43068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43068/commits/c47995a4e34155493aefd8d664f5471223822eef
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/qdigidoc/certs.patch      | 3309 -----------------
 pkgs/tools/security/qdigidoc/default.nix      |   51 +-
 pkgs/tools/security/qdigidoc/glibc-2_26.patch |  221 --
 pkgs/tools/security/qdigidoc/qt511.patch      |   62 +
 4 files changed, 89 insertions(+), 3554 deletions(-)
 delete mode 100644 pkgs/tools/security/qdigidoc/certs.patch
 delete mode 100644 pkgs/tools/security/qdigidoc/glibc-2_26.patch
 create mode 100644 pkgs/tools/security/qdigidoc/qt511.patch

[nixlore: this patch is 497290 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/security/qdigidoc/certs.patch b/pkgs/tools/security/qdigidoc/certs.patch
diff --git a/pkgs/tools/security/qdigidoc/default.nix b/pkgs/tools/security/qdigidoc/default.nix
diff --git a/pkgs/tools/security/qdigidoc/glibc-2_26.patch b/pkgs/tools/security/qdigidoc/glibc-2_26.patch
diff --git a/pkgs/tools/security/qdigidoc/qt511.patch b/pkgs/tools/security/qdigidoc/qt511.patch

The whole patch: https://github.com/NixOS/nixpkgs/commit/c47995a4e34155493aefd8d664f5471223822eef.patch

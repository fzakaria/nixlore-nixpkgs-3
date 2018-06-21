From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] qdigidoc: remove due lack of maintenance
Date: Thu, 21 Jun 2018 09:26:47 +0000
Message-ID: <42321.patch.620af18134bc@nixpkgs.nixlore.dev>
In-Reply-To: <42321@nixpkgs.nixlore.dev>
References: <42321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42321/commits/620af18134bc5a247c9bf9398540b9a12e2caf6b
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package fails to build and maintainer did not updated this package since
two years.
---
 pkgs/tools/security/qdigidoc/certs.patch      | 3309 -----------------
 pkgs/tools/security/qdigidoc/default.nix      |   43 -
 pkgs/tools/security/qdigidoc/glibc-2_26.patch |  221 --
 pkgs/top-level/all-packages.nix               |    1 -
 4 files changed, 3574 deletions(-)
 delete mode 100644 pkgs/tools/security/qdigidoc/certs.patch
 delete mode 100644 pkgs/tools/security/qdigidoc/default.nix
 delete mode 100644 pkgs/tools/security/qdigidoc/glibc-2_26.patch

[nixlore: this patch is 494934 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/security/qdigidoc/certs.patch b/pkgs/tools/security/qdigidoc/certs.patch
diff --git a/pkgs/tools/security/qdigidoc/default.nix b/pkgs/tools/security/qdigidoc/default.nix
diff --git a/pkgs/tools/security/qdigidoc/glibc-2_26.patch b/pkgs/tools/security/qdigidoc/glibc-2_26.patch
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/620af18134bc5a247c9bf9398540b9a12e2caf6b.patch

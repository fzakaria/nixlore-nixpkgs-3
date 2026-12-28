From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] git-buildpackage: fix pname for MetadataCheck
Date: Mon, 28 Dec 2026 00:55:33 +0000
Message-ID: <608285.patch.c7984f8d01b7@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/c7984f8d01b7581c953ea6ba5d9b778b37ecd11a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ref. #608011
---
 pkgs/by-name/gi/git-buildpackage/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-buildpackage/package.nix b/pkgs/by-name/gi/git-buildpackage/package.nix
index 59d5f5a07a16..e46a9e82e861 100644
--- a/pkgs/by-name/gi/git-buildpackage/package.nix
+++ b/pkgs/by-name/gi/git-buildpackage/package.nix
@@ -20,7 +20,7 @@
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "git-buildpackage";
+  pname = "gbp";
   version = "0.9.43";
   pyproject = true;
 

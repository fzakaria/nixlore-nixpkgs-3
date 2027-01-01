From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuxbox: 3.9.1 -> 3.10.0
Date: Fri, 01 Jan 2027 01:44:12 +0000
Message-ID: <610019.patch.51e6ee199c30@nixpkgs.nixlore.dev>
In-Reply-To: <610019@nixpkgs.nixlore.dev>
References: <610019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610019/commits/51e6ee199c301cfafc6b4892fac3427dd6d07331
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tuxbox/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tu/tuxbox/package.nix b/pkgs/by-name/tu/tuxbox/package.nix
index 906cc898ba0b..c131641704c2 100644
--- a/pkgs/by-name/tu/tuxbox/package.nix
+++ b/pkgs/by-name/tu/tuxbox/package.nix
@@ -5,14 +5,14 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "tuxbox";
-  version = "3.9.1";
+  version = "3.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AndyCappDev";
     repo = "tuxbox";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6qocxopN7TJhYVRXH4JPwbf3LJQuoPVz8Y+w0dIHYUM=";
+    hash = "sha256-qNmEh6t0fqSY1rCil+HYfnh5RdrcNhGWY9tG+nUJhWE=";
   };
 
   build-system = [ python3Packages.setuptools ];

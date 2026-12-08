From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/3]_ocamlPackages.x509:_1.2.0_=E2=86=92_1.2.1?=
Date: Tue, 08 Dec 2026 14:09:39 +0000
Message-ID: <599306.patch.1236a3e65182@nixpkgs.nixlore.dev>
In-Reply-To: <599306@nixpkgs.nixlore.dev>
References: <599306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599306/commits/1236a3e65182f4e1dbbca0011b5e9f7c260d62dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/x509/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/x509/default.nix b/pkgs/development/ocaml-modules/x509/default.nix
index 2d0a03451478..37b707e9a487 100644
--- a/pkgs/development/ocaml-modules/x509/default.nix
+++ b/pkgs/development/ocaml-modules/x509/default.nix
@@ -19,11 +19,11 @@
 
 buildDunePackage (finalAttrs: {
   pname = "x509";
-  version = "1.2.0";
+  version = "1.2.1";
 
   src = fetchurl {
     url = "https://github.com/mirleft/ocaml-x509/releases/download/v${finalAttrs.version}/x509-${finalAttrs.version}.tbz";
-    hash = "sha256-SD9SkJah/O3D+YJ7gmgZ1qKU+Xq6CPkD62v4n7D2FnQ=";
+    hash = "sha256-ZFWS+asETNpbVi0QO5sPiGvHtTaz2ks40/QdjhNUPME=";
   };
 
   checkInputs = [ alcotest ];

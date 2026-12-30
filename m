From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.symex: 0.2 -> 0.3
Date: Wed, 30 Dec 2026 11:20:25 +0000
Message-ID: <609395.patch.595212a3a754@nixpkgs.nixlore.dev>
In-Reply-To: <609395@nixpkgs.nixlore.dev>
References: <609395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609395/commits/595212a3a754e131427d7b4ffdeb4737a1b5e0fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/symex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/symex/default.nix b/pkgs/development/ocaml-modules/symex/default.nix
index ec116f1058d7..4523efcb941f 100644
--- a/pkgs/development/ocaml-modules/symex/default.nix
+++ b/pkgs/development/ocaml-modules/symex/default.nix
@@ -9,7 +9,7 @@
 
 buildDunePackage (finalAttrs: {
   pname = "symex";
-  version = "0.2";
+  version = "0.3";
 
   minimalOCamlVersion = "5.1";
 
@@ -17,7 +17,7 @@ buildDunePackage (finalAttrs: {
     owner = "ocamlpro";
     repo = "symex";
     tag = finalAttrs.version;
-    hash = "sha256-KX+OHiCsAHEw0kBWLUDVakIcshUNXLYjm2f2le75Mj8=";
+    hash = "sha256-4p7FnaNP4GPatkpWBwD3OZYFlkKzyNoQFf4Kdc/39wo=";
   };
 
   propagatedBuildInputs = [

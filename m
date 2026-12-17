From: "Lucas Ransan" <lucas@ransan.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] ocamlPackages.stmtl: 0.28.0 -> unstable-2026-12-09
Date: Thu, 17 Dec 2026 11:06:07 +0000
Message-ID: <603639.patch.0c0574778735@nixpkgs.nixlore.dev>
In-Reply-To: <603639@nixpkgs.nixlore.dev>
References: <603639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603639/commits/0c0574778735210bd4f8da8bf3b30ba259c03556
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/smtml/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/smtml/default.nix b/pkgs/development/ocaml-modules/smtml/default.nix
index 2de1bee2a8a0..f4ae3e78ca82 100644
--- a/pkgs/development/ocaml-modules/smtml/default.nix
+++ b/pkgs/development/ocaml-modules/smtml/default.nix
@@ -31,13 +31,13 @@
 
 buildDunePackage (finalAttrs: {
   pname = "smtml";
-  version = "0.28.0";
+  version = "unstable-2026-12-09";
 
   src = fetchFromGitHub {
     owner = "formalsec";
     repo = "smtml";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-TZMBUnw1AtsVUfLLQJ/gs0CBtnphBiREH99QP3VuAL0=";
+    rev = "ae9fbcd658295ef00841db1a48ca9141b561a4ed";
+    hash = "sha256-pPTqD8B1xtHYXdDg8ZnjcRgQgaZLkNxRnHYIRNtSTtU=";
   };
 
   minimalOCamlVersion = "4.14";

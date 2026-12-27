From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.tw: 1.3.0 -> 1.3.1
Date: Sun, 27 Dec 2026 22:59:22 +0000
Message-ID: <608260.patch.5c31f8b398b1@nixpkgs.nixlore.dev>
In-Reply-To: <608260@nixpkgs.nixlore.dev>
References: <608260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608260/commits/5c31f8b398b1423aa4d988988706ff3633dd1f3d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/tw/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/tw/default.nix b/pkgs/development/ocaml-modules/tw/default.nix
index 78941ea50f3e..1a163cadb8f6 100644
--- a/pkgs/development/ocaml-modules/tw/default.nix
+++ b/pkgs/development/ocaml-modules/tw/default.nix
@@ -10,7 +10,7 @@
 
 buildDunePackage (finalAttrs: {
   pname = "tw";
-  version = "1.3.0";
+  version = "1.3.1";
   minimalOCamlVersion = "5.2";
   __structuredAttrs = true;
 
@@ -18,7 +18,7 @@ buildDunePackage (finalAttrs: {
     owner = "samoht";
     repo = "tw";
     tag = finalAttrs.version;
-    hash = "sha256-76nHSGcmdk2QCb65aOWl/waCgJQ1ndMSlIOuifmI7HU=";
+    hash = "sha256-jIlT/qbH+O/GOlYx4r57fBJCOOm4XsOWfmyTfy8Z0Qs=";
   };
 
   propagatedBuildInputs = [ cascade ];

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.metadata: 0.3.2 -> 0.3.3
Date: Thu, 24 Dec 2026 20:01:16 +0000
Message-ID: <607012.patch.075be86a049c@nixpkgs.nixlore.dev>
In-Reply-To: <607012@nixpkgs.nixlore.dev>
References: <607012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607012/commits/075be86a049c97b6a3e59e3e10ee6304d70f1415
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/metadata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/metadata/default.nix b/pkgs/development/ocaml-modules/metadata/default.nix
index eadb978f3644..0a7ff44976d1 100644
--- a/pkgs/development/ocaml-modules/metadata/default.nix
+++ b/pkgs/development/ocaml-modules/metadata/default.nix
@@ -6,13 +6,13 @@
 
 buildDunePackage (finalAttrs: {
   pname = "metadata";
-  version = "0.3.2";
+  version = "0.3.3";
 
   src = fetchFromGitHub {
     owner = "savonet";
     repo = "ocaml-metadata";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-g76R1ziRv3VDl0IEJOm626m/ywDz+qgHtQg0uPb0MCU=";
+    hash = "sha256-yJ1dtA0eAChkVMViV4Yak3u+pY9X1GP+SlFVxr/C0bs=";
   };
 
   minimalOCamlVersion = "4.14";

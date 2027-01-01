From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] ocamlPackages.metadata: 0.3.2 -> 0.3.3
Date: Fri, 01 Jan 2027 09:52:05 +0000
Message-ID: <610097.patch.31be2ed69557@nixpkgs.nixlore.dev>
In-Reply-To: <610097@nixpkgs.nixlore.dev>
References: <610097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610097/commits/31be2ed69557852f47038033e743c7b1c0f1ba07
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 075be86a049c97b6a3e59e3e10ee6304d70f1415)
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

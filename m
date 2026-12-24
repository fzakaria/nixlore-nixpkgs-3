From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] visual-paradigm-ce: 18.1.20261211 -> 18.1.20261214
Date: Thu, 24 Dec 2026 14:05:03 +0000
Message-ID: <606933.patch.e23910df2cb3@nixpkgs.nixlore.dev>
In-Reply-To: <606933@nixpkgs.nixlore.dev>
References: <606933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606933/commits/e23910df2cb388daff5e76e7929926b157172759
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/visual-paradigm-ce/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/visual-paradigm-ce/package.nix b/pkgs/by-name/vi/visual-paradigm-ce/package.nix
index c3a8cee1c4d1..1dd5eabb6ae1 100644
--- a/pkgs/by-name/vi/visual-paradigm-ce/package.nix
+++ b/pkgs/by-name/vi/visual-paradigm-ce/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "visual-paradigm-ce";
-  version = "18.1.20261211";
+  version = "18.1.20261214";
 
   src =
     let
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://eu10-dl.visual-paradigm.com/visual-paradigm/vpce${majorMinor}/${suffix}/Visual_Paradigm_CE_${
         builtins.replaceStrings [ "." ] [ "_" ] majorMinor
       }_${suffix}_Linux64_InstallFree.tar.gz";
-      hash = "sha256-iV5oLJoEo0ozbfLV8WZTXSHje9oGRNaoLFeF7S4V3cM=";
+      hash = "sha256-upL5ZnuVkDDOPTfAhk+3GipwbjGTgtDLeEgwTkRZmRo=";
     };
 
   passthru.updateScript = writeScript "update-visual-paradigm-ce" ''

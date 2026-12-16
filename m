From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nam-shub-of-enki: 0-unstable-2026-11-13 -> 0-unstable-2026-12-14
Date: Wed, 16 Dec 2026 12:18:37 +0000
Message-ID: <603175.patch.f902a5b4b0b6@nixpkgs.nixlore.dev>
In-Reply-To: <603175@nixpkgs.nixlore.dev>
References: <603175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603175/commits/f902a5b4b0b6f083bab0144458132bcae063c1a1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c8dfff1b0cbe59895ee5f8a8e37def4c6e6e8e79)
---
 pkgs/by-name/na/nam-shub-of-enki/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/na/nam-shub-of-enki/package.nix b/pkgs/by-name/na/nam-shub-of-enki/package.nix
index af1b636edca5..5e1bb2e5ae09 100644
--- a/pkgs/by-name/na/nam-shub-of-enki/package.nix
+++ b/pkgs/by-name/na/nam-shub-of-enki/package.nix
@@ -14,7 +14,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "nam-shub-of-enki";
-  version = "0-unstable-2026-11-13";
+  version = "0-unstable-2026-12-14";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -23,13 +23,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     domain = "git.madhouse-project.org";
     owner = "iocaine";
     repo = "nam-shub-of-enki";
-    rev = "e520001663ac99fc7ec2d37c7da9193d95e5c3f4";
-    hash = "sha256-BPBE1FukoVNE5fCvYS54qMSBvtRvpt3Kuq2L+yOiJPs=";
+    rev = "c1c23d56319fb3bb9ef856a5e23c32f3100087a8";
+    hash = "sha256-8k6LSGf5PryWvkVM0tFlH0P2ezZfx6axWyAI7J+7JxA=";
   };
 
   pgpgpg = rustPlatform.buildRustPackage {
     pname = "pgpgpg";
-    version = "0-unstable-2026-05-27";
+    version = "0-unstable-2026-12-10";
 
     __structuredAttrs = true;
 
@@ -37,8 +37,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       domain = "git.madhouse-project.org";
       owner = "algernon";
       repo = "pgpgpg";
-      rev = "84da504e55c4860a7d72b2c121b7a0ecc5b118ca";
-      hash = "sha256-FSbxmuFerb6hs24Ety1/YCQd876oDe4wo3Fbjh3Mcoo=";
+      rev = "f3ab9185c29c2626a122a14ea788047925545769";
+      hash = "sha256-xLnJJaoAAmPcaIsEMCp/RSQPmbeRGEsWU+4qIqoJ1Tg=";
     };
 
     cargoHash = "sha256-Askh1l/tt32JoWuwjE3vKy1/5q20v/5B/PlPQTTX2pA=";

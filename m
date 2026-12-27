From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] saga: 9.14.4 -> 9.15.0
Date: Sun, 27 Dec 2026 13:12:28 +0000
Message-ID: <608043.patch.c529fc85efb4@nixpkgs.nixlore.dev>
In-Reply-To: <608043@nixpkgs.nixlore.dev>
References: <608043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608043/commits/c529fc85efb40ad37b09b6866c08d075f0a88189
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/saga/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/saga/package.nix b/pkgs/by-name/sa/saga/package.nix
index c754cbbe9385..99d4f32caa2c 100644
--- a/pkgs/by-name/sa/saga/package.nix
+++ b/pkgs/by-name/sa/saga/package.nix
@@ -43,11 +43,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "saga";
-  version = "9.14.4";
+  version = "9.15.0";
 
   src = fetchurl {
     url = "mirror://sourceforge/saga-gis/saga-${finalAttrs.version}.tar.gz";
-    hash = "sha256-Jmnt5ctlbmvYHV/GiC5Pyy00L0hGMu2VBgj/YlN2FPs=";
+    hash = "sha256-gHG9fvLlB83tX8f4PADGjNLtnwObn3zA+mMGI4iFRMc=";
   };
 
   sourceRoot = "saga-${finalAttrs.version}/saga-gis";

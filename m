From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] saga: 9.14.3 -> 9.14.4
Date: Tue, 15 Dec 2026 13:00:38 +0000
Message-ID: <602763.patch.9bad820a67bc@nixpkgs.nixlore.dev>
In-Reply-To: <602763@nixpkgs.nixlore.dev>
References: <602763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602763/commits/9bad820a67bc32aa11a4e7e5818dfcb3446674b7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/saga/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/saga/package.nix b/pkgs/by-name/sa/saga/package.nix
index f10ebd3b5362..c754cbbe9385 100644
--- a/pkgs/by-name/sa/saga/package.nix
+++ b/pkgs/by-name/sa/saga/package.nix
@@ -43,11 +43,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "saga";
-  version = "9.14.3";
+  version = "9.14.4";
 
   src = fetchurl {
     url = "mirror://sourceforge/saga-gis/saga-${finalAttrs.version}.tar.gz";
-    hash = "sha256-4skrHG9sKLdDJLqhKbXCy90zv3Khr/VTuyLM+YkEs/8=";
+    hash = "sha256-Jmnt5ctlbmvYHV/GiC5Pyy00L0hGMu2VBgj/YlN2FPs=";
   };
 
   sourceRoot = "saga-${finalAttrs.version}/saga-gis";

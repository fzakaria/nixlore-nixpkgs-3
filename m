From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scid-vs-pc: 4.27 -> 5.0
Date: Mon, 21 Dec 2026 00:54:59 +0000
Message-ID: <605286.patch.d1badf7a8c10@nixpkgs.nixlore.dev>
In-Reply-To: <605286@nixpkgs.nixlore.dev>
References: <605286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605286/commits/d1badf7a8c10acaf74f72d17675dfa6661edf2e2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scid-vs-pc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/scid-vs-pc/package.nix b/pkgs/by-name/sc/scid-vs-pc/package.nix
index da02305d4768..0cda0ccdee73 100644
--- a/pkgs/by-name/sc/scid-vs-pc/package.nix
+++ b/pkgs/by-name/sc/scid-vs-pc/package.nix
@@ -13,11 +13,11 @@
 
 tcl.mkTclDerivation (finalAttrs: {
   pname = "scid-vs-pc";
-  version = "4.27";
+  version = "5.0";
 
   src = fetchurl {
     url = "mirror://sourceforge/scidvspc/scid_vs_pc-${finalAttrs.version}.tgz";
-    hash = "sha256-aWN1w46dOW7VMACs8huvUsACtk3ggIS6BZ51BM9k+VM=";
+    hash = "sha256-g4xDClRgXNZ3fNDYftNCrB4AuZW/ZJvlTps+/5XVvX8=";
   };
 
   postPatch = ''

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] unrar: 7.3.2 -> 7.3.3
Date: Sat, 21 Nov 2026 12:31:29 +0000
Message-ID: <591265.patch.384d5f972642@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/384d5f9726421b0f9252fa96e8198356440ece13
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unrar/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unrar/package.nix b/pkgs/by-name/un/unrar/package.nix
index 9b8415164e00..cdb9d643a547 100644
--- a/pkgs/by-name/un/unrar/package.nix
+++ b/pkgs/by-name/un/unrar/package.nix
@@ -6,12 +6,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "unrar";
-  version = "7.3.2";
+  version = "7.3.3";
 
   src = fetchzip {
     url = "https://www.rarlab.com/rar/unrarsrc-${finalAttrs.version}.tar.gz";
     stripRoot = false;
-    hash = "sha256-zaeQ+w9T95xx5GDluTaRf9onqyybiMYXtcrr++izBDE=";
+    hash = "sha256-zMux+5fKRBWF24t2U3sPWlefZZeQ4CV+0Tu4HT0WkvE=";
   };
 
   sourceRoot = finalAttrs.src.name;

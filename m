From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] merve: 1.2.2 -> 1.2.3
Date: Thu, 24 Dec 2026 09:42:25 +0000
Message-ID: <606832.patch.bb42d8f9f8dc@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/bb42d8f9f8dc3cd475e940f0e8b678540527a255
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094225.PG7htWLrdeGj0x038fLa1rCK8Ftx4GV_ct6qmS8Id2w@z>

(cherry picked from commit f3a311fceeed377f7314362b105106ad5178e8b4)
---
 pkgs/by-name/me/merve/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/merve/package.nix b/pkgs/by-name/me/merve/package.nix
index 08a38426257f..18dfe6b7c244 100644
--- a/pkgs/by-name/me/merve/package.nix
+++ b/pkgs/by-name/me/merve/package.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "merve";
-  version = "1.2.2";
+  version = "1.2.3";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "nodejs";
     repo = "merve";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CrdQNAAUbV9k15IFEQjYiMpwbj3iE7imjnN6HloTk40=";
+    hash = "sha256-M8GDrUp4kPepX9VR8VdMmJusKKQl7sGx2L64IFtv5nM=";
   };
 
   doCheck = true;

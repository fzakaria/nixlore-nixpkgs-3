From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] league-of-moveable-type: fix long description
Date: Thu, 07 Sep 2017 10:33:01 +0000
Message-ID: <29074.patch.bead8c6048de@nixpkgs.nixlore.dev>
In-Reply-To: <29074@nixpkgs.nixlore.dev>
References: <29074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29074/commits/bead8c6048de7e8539b72b55b34d86d892727d7b
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7889758c12bfddd36cc9b385df3dc9fe4386b2bb)
---
 pkgs/data/fonts/league-of-moveable-type/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/data/fonts/league-of-moveable-type/default.nix b/pkgs/data/fonts/league-of-moveable-type/default.nix
index 82ceebae3275..3fac3024dd4f 100644
--- a/pkgs/data/fonts/league-of-moveable-type/default.nix
+++ b/pkgs/data/fonts/league-of-moveable-type/default.nix
@@ -34,10 +34,11 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Font Collection by The League of Moveable Type";
 
-    longDescription = '' We're done with the tired old fontstacks of
-      yesteryear. The web is no longer limited, and now it's time to raise
-      our standards. Since 2009, The League has given only the most
-      well-made, free & open-source, @font-face ready fonts.
+    longDescription = ''
+      We're done with the tired old fontstacks of yesteryear. The web
+      is no longer limited, and now it's time to raise our standards.
+      Since 2009, The League has given only the most well-made, free &
+      open-source, @font-face ready fonts.
     '';
 
     homepage = https://www.theleagueofmoveabletype.com/;

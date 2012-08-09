From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] boomerang: Fix endless loop in createDirectory().
Date: Thu, 09 Aug 2012 17:06:23 +0000
Message-ID: <94.patch.a6e266306f58@nixpkgs.nixlore.dev>
In-Reply-To: <94@nixpkgs.nixlore.dev>
References: <94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94/commits/a6e266306f5852a850ce4838dc1634622ad6122b
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix is on GitHub, so changing the git URL to point to the commit ID of my fix.
---
 pkgs/development/tools/boomerang/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/boomerang/default.nix b/pkgs/development/tools/boomerang/default.nix
index 3cfa5e8eb5bc..0f9035f9d391 100644
--- a/pkgs/development/tools/boomerang/default.nix
+++ b/pkgs/development/tools/boomerang/default.nix
@@ -15,9 +15,9 @@ stdenv.mkDerivation {
   '';
 
   src = fetchgit {
-    url = "git://github.com/andrew-aladev/boomerang.git";
-    rev = "c0ad5c1f64091725b4ca7f63c57edd3d3bc74a57";
-    sha256 = "76d8512db672bad1322943172046e4b450c5fa509e4141457b3dc60493852fcc";
+    url = "git://github.com/aszlig/boomerang.git";
+    rev = "d0b147a5dfc915a5fa8fe6c517e66a049a37bf22";
+    sha256 = "6cfd95a3539ff45c18b17de76407568b0d0c17fde4e45dda54486c7eac113969";
   };
 
   meta = {

From: "Jordi" <logann2019@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Licence to GPLv2+
Date: Sun, 21 Apr 2013 16:53:05 +0000
Message-ID: <474.patch.4ed2c8181748@nixpkgs.nixlore.dev>
In-Reply-To: <474@nixpkgs.nixlore.dev>
References: <474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474/commits/4ed2c8181748cb8be2b388d6536c32acbc8562b2
X-GitHub-Login: logann2019
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/autocutsel/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/X11/autocutsel/default.nix b/pkgs/tools/X11/autocutsel/default.nix
index 588f741ea1b8..ad0165bd87a6 100644
--- a/pkgs/tools/X11/autocutsel/default.nix
+++ b/pkgs/tools/X11/autocutsel/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation {
   meta = {
     homepage = "http://www.nongnu.org/autocutsel/";
     description = "Autocutsel tracks changes in the server's cutbuffer and CLIPBOARD selection.";
-    license = "GNU/GPL";
+    license = "GPLv2+";
     maintainers = with stdenv.lib.maintainers; [];
     platforms = with stdenv.lib.platforms; all;
   };

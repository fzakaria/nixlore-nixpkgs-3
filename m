From: "Jordi" <logann2019@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Fix indention, remove maintainers.
Date: Sun, 21 Apr 2013 16:53:06 +0000
Message-ID: <474.patch.97de12b58ebd@nixpkgs.nixlore.dev>
In-Reply-To: <474@nixpkgs.nixlore.dev>
References: <474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474/commits/97de12b58ebdfe150808eb819d85e8ed8987c1da
X-GitHub-Login: logann2019
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/autocutsel/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/X11/autocutsel/default.nix b/pkgs/tools/X11/autocutsel/default.nix
index ad0165bd87a6..871dc5e130a6 100644
--- a/pkgs/tools/X11/autocutsel/default.nix
+++ b/pkgs/tools/X11/autocutsel/default.nix
@@ -13,15 +13,14 @@ stdenv.mkDerivation {
  
   buildInputs = [ libX11 libXaw ];
   installPhase = ''
-   mkdir -p $out/bin
-   cp autocutsel $out/bin/
-   '';
+    mkdir -p $out/bin
+    cp autocutsel $out/bin/
+  '';
 
   meta = {
     homepage = "http://www.nongnu.org/autocutsel/";
     description = "Autocutsel tracks changes in the server's cutbuffer and CLIPBOARD selection.";
     license = "GPLv2+";
-    maintainers = with stdenv.lib.maintainers; [];
     platforms = with stdenv.lib.platforms; all;
   };
 }

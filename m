From: "GRBurst" <JuliusE89@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Fix meta description to fit contribution guidelines
Date: Thu, 13 Jul 2017 00:31:17 +0000
Message-ID: <27345.patch.64c06fdfc1fd@nixpkgs.nixlore.dev>
In-Reply-To: <27345@nixpkgs.nixlore.dev>
References: <27345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27345/commits/64c06fdfc1fd448e6cbe10e8838cb4496fc516c0
X-GitHub-Login: GRBurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/xcwd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/X11/xcwd/default.nix b/pkgs/tools/X11/xcwd/default.nix
index 40218c82c6ad..1a2704acad9a 100644
--- a/pkgs/tools/X11/xcwd/default.nix
+++ b/pkgs/tools/X11/xcwd/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = {
-    description = "xcwd - X current working directory";
+    description = "A simple tool which print the current working directory of the currently focused window";
     homepage = https://github.com/schischi/xcwd;
     maintainers = [ stdenv.lib.maintainers.grburst ];
     license = stdenv.lib.licenses.bsd3;

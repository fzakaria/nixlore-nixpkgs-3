From: "Taylor \"Nekroze\" Lawson" <nekroze.lawson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Corrected description to match contribution guide lines
Date: Fri, 20 May 2016 11:46:51 +0000
Message-ID: <15574.patch.3e10cd1bafde@nixpkgs.nixlore.dev>
In-Reply-To: <15574@nixpkgs.nixlore.dev>
References: <15574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15574/commits/3e10cd1bafde0bc8c7fe49cd2dd3391f90625b99
X-GitHub-Login: Nekroze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ldc/calypso.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/ldc/calypso.nix b/pkgs/development/compilers/ldc/calypso.nix
index 4c9d76b8465a..9211b7693ffb 100644
--- a/pkgs/development/compilers/ldc/calypso.nix
+++ b/pkgs/development/compilers/ldc/calypso.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = {
-    description = "LDC fork to experiment direct interfacing with C++.";
+    description = "Fork of LDC to experiment direct interfacing with C++";
     hompage = https://github.com/Syniurge/Calypso;
     priority = 10;
     platforms = stdenv.lib.platforms.unix;

From: "Nathaniel Baxter" <nathaniel.baxter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unrar: Fixed license typo
Date: Sat, 06 Sep 2014 10:55:28 +0000
Message-ID: <3988.patch.4a1a77a432ce@nixpkgs.nixlore.dev>
In-Reply-To: <3988@nixpkgs.nixlore.dev>
References: <3988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3988/commits/4a1a77a432cec719c2fdcf3e36a02afb09dde3fe
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/archivers/unrar/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/archivers/unrar/default.nix b/pkgs/tools/archivers/unrar/default.nix
index a13c4c3b70bd..9ef93a30b681 100644
--- a/pkgs/tools/archivers/unrar/default.nix
+++ b/pkgs/tools/archivers/unrar/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation {
   meta = with stdenv.lib; {
     description = "Utility for RAR archives";
     homepage = http://www.rarlab.com/;
-    license = licenses.unfree-redistributable;
+    license = licenses.unfreeRedistributable;
     maintainers = [ maintainers.emery ];
     platforms = platforms.all;
   };

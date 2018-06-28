From: "Michael Gough" <innovative.engineer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/17] correct license
Date: Thu, 28 Jun 2018 21:19:15 +0000
Message-ID: <42745.patch.b18327941eb6@nixpkgs.nixlore.dev>
In-Reply-To: <42745@nixpkgs.nixlore.dev>
References: <42745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42745/commits/b18327941eb6ed95049d38fe6c58862380da705d
X-GitHub-Login: fragamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/hmetis/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/math/hmetis/default.nix b/pkgs/applications/science/math/hmetis/default.nix
index 837f75412cd1..09bded3e577d 100644
--- a/pkgs/applications/science/math/hmetis/default.nix
+++ b/pkgs/applications/science/math/hmetis/default.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
   meta = with stdenv.lib; {
     description = "hMETIS is a set of programs for partitioning hypergraphs";
     homepage = http://glaros.dtc.umn.edu/gkhome/metis/hmetis/overview;  
-    license = licenses.gpl3Plus;
+    license = licenses.unfree;
     platforms = [ "i686-linux" "x86_64-linux" ];
   };
 }

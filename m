From: "Michael Gough" <innovative.engineer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] correct home page
Date: Thu, 28 Jun 2018 21:19:14 +0000
Message-ID: <42745.patch.0e4818cc834b@nixpkgs.nixlore.dev>
In-Reply-To: <42745@nixpkgs.nixlore.dev>
References: <42745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42745/commits/0e4818cc834bb8b29c794c70ff64f5619aaef419
X-GitHub-Login: fragamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/hmetis/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/math/hmetis/default.nix b/pkgs/applications/science/math/hmetis/default.nix
index 5cab9d8aff50..837f75412cd1 100644
--- a/pkgs/applications/science/math/hmetis/default.nix
+++ b/pkgs/applications/science/math/hmetis/default.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     description = "hMETIS is a set of programs for partitioning hypergraphs";
-    homepage = http://www.gnu.org/software/hello/manual/;
+    homepage = http://glaros.dtc.umn.edu/gkhome/metis/hmetis/overview;  
     license = licenses.gpl3Plus;
     platforms = [ "i686-linux" "x86_64-linux" ];
   };

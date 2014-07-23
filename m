From: "Luke Clifton" <ltclifton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Changed to correct license from licenses.*
Date: Wed, 23 Jul 2014 13:24:54 +0000
Message-ID: <3352.patch.dcb226deb787@nixpkgs.nixlore.dev>
In-Reply-To: <3352@nixpkgs.nixlore.dev>
References: <3352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3352/commits/dcb226deb787df743e04677f3dcbf6fec4c51dfb
X-GitHub-Login: luke-clifton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/abduco/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/abduco/default.nix b/pkgs/tools/misc/abduco/default.nix
index 772c0b982a7a..a3f5c4a1d61e 100644
--- a/pkgs/tools/misc/abduco/default.nix
+++ b/pkgs/tools/misc/abduco/default.nix
@@ -7,7 +7,7 @@ stdenv.mkDerivation rec {
 
     meta = {
         homepage = http://brain-dump.org/projects/abduco;
-        license = "bsd";
+        license = licenses.isc;
         description = "Allows programs to be run independently from its controlling terminal";
         platforms = with platforms; linux;
     };

From: "Ryan Artecona" <ryanartecona@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yamdi: change src url to sourceforge mirror
Date: Wed, 16 Mar 2016 16:43:40 +0000
Message-ID: <13965.patch.5569b982f51c@nixpkgs.nixlore.dev>
In-Reply-To: <13965@nixpkgs.nixlore.dev>
References: <13965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13965/commits/5569b982f51c045386ae23a1aceaec444706245d
X-GitHub-Login: ryanartecona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/video/yamdi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/video/yamdi/default.nix b/pkgs/tools/video/yamdi/default.nix
index a0594141adfe..e995f9e3a4f6 100644
--- a/pkgs/tools/video/yamdi/default.nix
+++ b/pkgs/tools/video/yamdi/default.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
   # Source repo is also available here:
   # https://github.com/ioppermann/yamdi
   src = fetchurl {
-    url = "https://downloads.sourceforge.net/project/yamdi/yamdi/${version}/yamdi-${version}.tar.gz";
+    url = "mirror://sourceforge/yamdi/yamdi-${version}.tar.gz";
     sha256 = "4a6630f27f6c22bcd95982bf3357747d19f40bd98297a569e9c77468b756f715";
   };
 

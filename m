From: "Nicolas Pouillard" <nicolas.pouillard@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [ragel] Fix the URL to fetch the sources for ragel
Date: Thu, 22 Jan 2015 13:22:32 +0000
Message-ID: <5897.patch.383768cc85b4@nixpkgs.nixlore.dev>
In-Reply-To: <5897@nixpkgs.nixlore.dev>
References: <5897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5897/commits/383768cc85b4e8ff3e42e27d6bb2d5e53d9ff2be
X-GitHub-Login: np
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/parsing/ragel/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/parsing/ragel/default.nix b/pkgs/development/tools/parsing/ragel/default.nix
index 0ae6cf92b4ef..e55a2015a705 100644
--- a/pkgs/development/tools/parsing/ragel/default.nix
+++ b/pkgs/development/tools/parsing/ragel/default.nix
@@ -7,7 +7,7 @@ stdenv.mkDerivation rec {
   version = "6.9";
 
   src = fetchurl {
-    url = "http://www.colm.net/wp-content/uploads/2014/10/${name}.tar.gz";
+    url = "http://www.colm.net/files/ragel/${name}.tar.gz";
     sha256 = "02k6rwh8cr95f1p5sjjr3wa6dilg06572xz1v71dk8awmc7vw1vf";
   };
 

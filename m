From: "d10n" <david@bitinvert.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postman: 6.7.3 -> 7.0.6
Date: Thu, 28 Mar 2019 20:23:46 +0000
Message-ID: <58502.patch.16a416bf43df@nixpkgs.nixlore.dev>
In-Reply-To: <58502@nixpkgs.nixlore.dev>
References: <58502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58502/commits/16a416bf43df302bf466d76e541146ad8dd194af
X-GitHub-Login: d10n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/postman/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/postman/default.nix b/pkgs/development/web/postman/default.nix
index 5466bb8c7c84..e80da5bc0d88 100644
--- a/pkgs/development/web/postman/default.nix
+++ b/pkgs/development/web/postman/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   name = "postman-${version}";
-  version = "6.7.3";
+  version = "7.0.6";
 
   src = fetchurl {
     url = "https://dl.pstmn.io/download/version/${version}/linux64";
-    sha256 = "04gfdb2pk2y8yv9ixq4ac5pk0rdfspd0810izij3hjnyqlv32hfg";
+    sha256 = "8b97c3203d880413f3c9010aab867517c0a05d66a1d6b193afe07c3467dbbd4c";
     name = "${name}.tar.gz";
   };
 

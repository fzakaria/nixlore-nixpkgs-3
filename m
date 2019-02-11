From: "David Gazdos" <david@gazdos.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postman: 6.7.1 -> 6.7.3
Date: Mon, 11 Feb 2019 22:14:57 +0000
Message-ID: <55585.patch.818eff005681@nixpkgs.nixlore.dev>
In-Reply-To: <55585@nixpkgs.nixlore.dev>
References: <55585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55585/commits/818eff005681e55d432ddfe73d0817adced396c2
X-GitHub-Login: Dlahacz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/postman/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/postman/default.nix b/pkgs/development/web/postman/default.nix
index 79524b64d703..5466bb8c7c84 100644
--- a/pkgs/development/web/postman/default.nix
+++ b/pkgs/development/web/postman/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   name = "postman-${version}";
-  version = "6.7.1";
+  version = "6.7.3";
 
   src = fetchurl {
     url = "https://dl.pstmn.io/download/version/${version}/linux64";
-    sha256 = "1x8jj0xs67wi0qj6x22h54crndml6fl8a128s57v058fyxji6brx";
+    sha256 = "04gfdb2pk2y8yv9ixq4ac5pk0rdfspd0810izij3hjnyqlv32hfg";
     name = "${name}.tar.gz";
   };
 

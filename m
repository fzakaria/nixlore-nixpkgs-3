From: "d10n" <david@bitinvert.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] postman: 7.0.6 -> 7.0.7
Date: Wed, 03 Apr 2019 18:16:18 +0000
Message-ID: <58944.patch.5dbc956869de@nixpkgs.nixlore.dev>
In-Reply-To: <58944@nixpkgs.nixlore.dev>
References: <58944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58944/commits/5dbc956869dec56e5d2a7da1bd1a4aaada6fe77a
X-GitHub-Login: d10n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/postman/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/postman/default.nix b/pkgs/development/web/postman/default.nix
index e80da5bc0d88..66d17f671731 100644
--- a/pkgs/development/web/postman/default.nix
+++ b/pkgs/development/web/postman/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   name = "postman-${version}";
-  version = "7.0.6";
+  version = "7.0.7";
 
   src = fetchurl {
     url = "https://dl.pstmn.io/download/version/${version}/linux64";
-    sha256 = "8b97c3203d880413f3c9010aab867517c0a05d66a1d6b193afe07c3467dbbd4c";
+    sha256 = "47be1b955759520f3a2c7dcdecb85b4c52c38df717da294ba184f46f2058014a";
     name = "${name}.tar.gz";
   };
 

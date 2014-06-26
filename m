From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/95] axis: fix download url (the old one is dead)
Date: Thu, 26 Jun 2014 01:45:26 +0000
Message-ID: <3085.patch.34459bb3dff5@nixpkgs.nixlore.dev>
In-Reply-To: <3085@nixpkgs.nixlore.dev>
References: <3085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3085/commits/34459bb3dff5823a21aff4c5c9e2ed43304fe08b
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/axis/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/axis/default.nix b/pkgs/development/libraries/axis/default.nix
index 0d35ae6aad61..be11098d2c79 100644
--- a/pkgs/development/libraries/axis/default.nix
+++ b/pkgs/development/libraries/axis/default.nix
@@ -5,7 +5,7 @@ stdenv.mkDerivation {
   directory = "axis-1_3";
   builder = ./builder.sh;
   src = fetchurl {
-    url = "http://apache.cs.uu.nl/dist/ws/axis/1_3/axis-bin-1_3.tar.gz";
+    url = "http://archive.apache.org/dist/ws/axis/1_3/axis-bin-1_3.tar.gz";
     md5 = "dd8203f08c37872f4fd2bfb45c4bfe04";
   };
   inherit stdenv;

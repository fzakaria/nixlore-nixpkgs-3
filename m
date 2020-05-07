From: "Kevin Rauscher" <kevin.rauscher@tomahna.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scalafmt: 2.5.0 -> 2.5.1
Date: Thu, 07 May 2020 07:59:52 +0000
Message-ID: <87170.patch.e7d5b48e215b@nixpkgs.nixlore.dev>
In-Reply-To: <87170@nixpkgs.nixlore.dev>
References: <87170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87170/commits/e7d5b48e215bc30d56409123eb4aace7ef719583
X-GitHub-Login: Tomahna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/scalafmt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/scalafmt/default.nix b/pkgs/development/tools/scalafmt/default.nix
index ec9de0610ea9..89970c7dc983 100644
--- a/pkgs/development/tools/scalafmt/default.nix
+++ b/pkgs/development/tools/scalafmt/default.nix
@@ -2,7 +2,7 @@
 
 let
   baseName = "scalafmt";
-  version = "2.5.0";
+  version = "2.5.1";
   deps = stdenv.mkDerivation {
     name = "${baseName}-deps-${version}";
     buildCommand = ''
@@ -13,7 +13,7 @@ let
     '';
     outputHashMode = "recursive";
     outputHashAlgo = "sha256";
-    outputHash     = "1m7jdgndbjynhl98an6g9gxxpp9bd6p3xqgzfilak8pamjkdwdp4";
+    outputHash     = "113dn10y0q8d2agr0g4cnx5fzdxjcz67i9089j86nn5i76wilm5s";
   };
 in
 stdenv.mkDerivation {

From: "Evan Danaher" <github@edanaher.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] s/stdenv.lib/lib/. Thanks, GrahamcOfBorg :)
Date: Sat, 17 Feb 2018 20:26:23 +0000
Message-ID: <35083.patch.c553106020a6@nixpkgs.nixlore.dev>
In-Reply-To: <35083@nixpkgs.nixlore.dev>
References: <35083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35083/commits/c553106020a67267bd4303cf806e52d6cc50e86d
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/pebblesdk/pebble-libs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/mobile/pebblesdk/pebble-libs.nix b/pkgs/development/mobile/pebblesdk/pebble-libs.nix
index 84192c0b9cca..703291a6a651 100644
--- a/pkgs/development/mobile/pebblesdk/pebble-libs.nix
+++ b/pkgs/development/mobile/pebblesdk/pebble-libs.nix
@@ -71,7 +71,7 @@ rec {
 
     nativeBuildInputs = [ pytestrunner ];
 
-    meta = with stdenv.lib; {
+    meta = with lib; {
       homepage = https://progressbar-2.readthedocs.io/en/latest/;
       description = "Text progressbar library for python";
       license = licenses.bsd3;

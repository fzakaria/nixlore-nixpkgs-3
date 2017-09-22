From: "volth" <volth@webmaster.ms>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] haxe: 3.4.2 -> 3.4.3
Date: Fri, 22 Sep 2017 15:06:19 +0000
Message-ID: <29669.patch.64e3f1f1d3b3@nixpkgs.nixlore.dev>
In-Reply-To: <29669@nixpkgs.nixlore.dev>
References: <29669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29669/commits/64e3f1f1d3b37e49b341820be1fcd779e2a54a27
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9efe27ee3b7fbbd8ed858b02e5f810e3e7958281)
---
 pkgs/development/compilers/haxe/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/haxe/default.nix b/pkgs/development/compilers/haxe/default.nix
index ca41545eb451..a937b42c4b59 100644
--- a/pkgs/development/compilers/haxe/default.nix
+++ b/pkgs/development/compilers/haxe/default.nix
@@ -72,8 +72,8 @@ in {
     '';
   };
   haxe_3_4 = generic {
-    version = "3.4.2";
-    sha256 = "1m5fp183agqv8h3ynhxw4kndkpq2d6arysmirv3zl3vz5crmpwqd";
+    version = "3.4.3";
+    sha256 = "1rrbrc81pilq0d691kp22yjwvvg0kw7q9b9npdghga2ks0hzpr02";
     prePatch = ''
       sed -i -e 's|"/usr/lib/haxe/std/";|"'"$out/lib/haxe/std/"'";\n&|g' src/main.ml
       sed -i -e 's|"neko"|"${neko}/bin/neko"|g' extra/haxelib_src/src/haxelib/client/Main.hx

From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] insert-dylib: 0-unstable-2016-08-28 -> 0-unstable-2026-11-16
Date: Sun, 27 Dec 2026 00:57:24 +0000
Message-ID: <607836.patch.79055d6625e3@nixpkgs.nixlore.dev>
In-Reply-To: <607836@nixpkgs.nixlore.dev>
References: <607836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607836/commits/79055d6625e34ae6e306a9de0d1f86fbadcbef9e
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/in/insert-dylib/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/in/insert-dylib/package.nix b/pkgs/by-name/in/insert-dylib/package.nix
index f3ea2c9a09eb..6dff0b815e38 100644
--- a/pkgs/by-name/in/insert-dylib/package.nix
+++ b/pkgs/by-name/in/insert-dylib/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation {
   pname = "insert-dylib";
-  version = "0-unstable-2016-08-28";
+  version = "0-unstable-2026-11-16";
 
   src = fetchFromGitHub {
     owner = "Tyilo";
     repo = "insert_dylib";
-    rev = "c8beef66a08688c2feeee2c9b6eaf1061c2e67a9";
-    hash = "sha256-yq+NRU+3uBY0A7tRkK2RFKVb0+XtWy6cTH7va4BH4ys=";
+    rev = "ce8b08ccc71bf3dd832b5b0c3296284dd2940f86";
+    hash = "sha256-y5acUJHWbGrj9WVkxLBtMYwftMKfCfxFEQms1ZwASF4=";
   };
 
   buildPhase = ''
@@ -35,7 +35,7 @@ stdenv.mkDerivation {
   meta = {
     description = "Command line utility for inserting a dylib load command into a Mach-O binary";
     homepage = "https://github.com/tyilo/insert_dylib";
-    license = lib.licenses.unfree; # no license specified
+    license = lib.licenses.mit;
     mainProgram = "insert_dylib";
     maintainers = with lib.maintainers; [ wegank ];
     platforms = lib.platforms.darwin;

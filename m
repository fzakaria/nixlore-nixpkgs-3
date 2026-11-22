From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_03/24]_jasmin-compiler:_2026.09.0_=E2=86=92_2026.09.1?=
Date: Sun, 22 Nov 2026 08:01:34 +0000
Message-ID: <591631.patch.392a9e5e52b0@nixpkgs.nixlore.dev>
In-Reply-To: <591631@nixpkgs.nixlore.dev>
References: <591631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591631/commits/392a9e5e52b0d3b8b5d65a16e2600e1fc252dbca
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jasmin-compiler/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ja/jasmin-compiler/package.nix b/pkgs/by-name/ja/jasmin-compiler/package.nix
index 5a1c116b1a97..983d8e134b38 100644
--- a/pkgs/by-name/ja/jasmin-compiler/package.nix
+++ b/pkgs/by-name/ja/jasmin-compiler/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jasmin-compiler";
-  version = "2026.09.0";
+  version = "2026.09.1";
 
   src = fetchurl {
     url = "https://github.com/jasmin-lang/jasmin/releases/download/v${finalAttrs.version}/jasmin-compiler-v${finalAttrs.version}.tar.bz2";
-    hash = "sha256-Ef7Fce+597Okf+oyS04qaCieC3OyJI0jfszxObUhgZA=";
+    hash = "sha256-XYdXZ7wZoLfJlvQYZEn8dxjI5GiEUe4ijnWChxYpkjM=";
   };
 
   nativeBuildInputs = with ocamlPackages; [

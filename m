From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] verifast: 25.08 -> 26.10
Date: Wed, 16 Dec 2026 11:55:09 +0000
Message-ID: <603162.patch.3a99bef5e714@nixpkgs.nixlore.dev>
In-Reply-To: <603162@nixpkgs.nixlore.dev>
References: <603162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603162/commits/3a99bef5e714dca982fa9088731280e4ef7f2a00
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ve/verifast/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ve/verifast/package.nix b/pkgs/by-name/ve/verifast/package.nix
index 1a7d3fee7291..a329d613238c 100644
--- a/pkgs/by-name/ve/verifast/package.nix
+++ b/pkgs/by-name/ve/verifast/package.nix
@@ -8,7 +8,7 @@
 
 let
   pname = "verifast";
-  version = "25.08";
+  version = "26.10";
 in
 stdenv.mkDerivation (
   finalAttrs:
@@ -16,11 +16,11 @@ stdenv.mkDerivation (
     srcs = {
       x86_64-linux = fetchurl {
         url = "https://github.com/verifast/verifast/releases/download/${finalAttrs.version}/${pname}-${finalAttrs.version}-linux.tar.gz";
-        hash = "sha256-HkABnWrdkb9yFByG9AB/L+Hu9n9FPLf7jx9at9MdUJ8=";
+        hash = "sha256-WtKmWZdFf9WZaif5MQfvflLJDA0StjtuZ/esvHPpDv0=";
       };
       aarch64-darwin = fetchurl {
         url = "https://github.com/verifast/verifast/releases/download/${finalAttrs.version}/${pname}-${finalAttrs.version}-macos-aarch.tar.gz";
-        hash = "sha256-/UicTlA4lFRk3OBgcsiS8YtDGmb7R7d6zeVLZo49HV8=";
+        hash = "sha256-ZVcPyhrKFMU3LE9eD/W15rYyUCHwEfhL2oUXVHcdgsM=";
       };
     };
   in

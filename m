From: "Samuel Leathers" <disasm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "udisks: 2.8.0 -> 2.8.1"
Date: Thu, 27 Sep 2018 17:39:11 +0000
Message-ID: <47433.patch.8605d1bb1e01@nixpkgs.nixlore.dev>
In-Reply-To: <47433@nixpkgs.nixlore.dev>
References: <47433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47433/commits/8605d1bb1e0196ee73d91b1b499e6611653aed2c
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/udisks/2-default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/udisks/2-default.nix b/pkgs/os-specific/linux/udisks/2-default.nix
index a816a2139395..78ab6b37532d 100644
--- a/pkgs/os-specific/linux/udisks/2-default.nix
+++ b/pkgs/os-specific/linux/udisks/2-default.nix
@@ -6,7 +6,7 @@
 }:
 
 let
-  version = "2.8.1";
+  version = "2.8.0";
 in stdenv.mkDerivation rec {
   name = "udisks-${version}";
 
@@ -14,7 +14,7 @@ in stdenv.mkDerivation rec {
     owner = "storaged-project";
     repo = "udisks";
     rev = name;
-    sha256 = "073iqa0pwa7ab0qw33h3ic89508a78incmg6rq914d6br7s030zy";
+    sha256 = "110g3vyai3p6vjzy01yd0bbvxk7n7dl5glxf54f3jvqf0zmaqipx";
   };
 
   outputs = [ "out" "man" "dev" "devdoc" ];

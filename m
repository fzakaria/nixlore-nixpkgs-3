From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] rofi-menugen: fix version date
Date: Thu, 21 May 2026 14:28:44 +0000
Message-ID: <522675.patch.bbfd6d245102@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/bbfd6d2451027a9aef3d01e954782d757a7cc147
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/octotep/menugen/commit/168efd2608fdb88b1aff3e0244bda8402169f207 was made at 2016-02-16
---
 pkgs/by-name/ro/rofi-menugen/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/rofi-menugen/package.nix b/pkgs/by-name/ro/rofi-menugen/package.nix
index 55fd7ac1f2a7..0b3f7cf336e2 100644
--- a/pkgs/by-name/ro/rofi-menugen/package.nix
+++ b/pkgs/by-name/ro/rofi-menugen/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation {
   pname = "rofi-menugen";
-  version = "0-unstable-2015-12-28";
+  version = "0-unstable-2016-02-16";
 
   src = fetchFromGitHub {
     owner = "octotep";

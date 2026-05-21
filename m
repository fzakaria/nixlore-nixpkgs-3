From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] rtl8192su-firmware: fix version date
Date: Thu, 21 May 2026 14:28:27 +0000
Message-ID: <522675.patch.a7472f386609@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/a7472f3866090a6d3ee96947665128ac761e79b7
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/chunkeey/rtl8192su/commit/c00112c9a14133290fe30bd3b44e45196994cb1c was made at 2016-12-17
---
 pkgs/by-name/rt/rtl8192su-firmware/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/rt/rtl8192su-firmware/package.nix b/pkgs/by-name/rt/rtl8192su-firmware/package.nix
index ae78bc92c8d9..765237491040 100644
--- a/pkgs/by-name/rt/rtl8192su-firmware/package.nix
+++ b/pkgs/by-name/rt/rtl8192su-firmware/package.nix
@@ -5,7 +5,7 @@
 }:
 stdenvNoCC.mkDerivation {
   pname = "rtl8192su-firmware";
-  version = "0-unstable-2016-10-05";
+  version = "0-unstable-2016-12-17";
 
   src = fetchFromGitHub {
     owner = "chunkeey";

From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lightdm-slick-greeter: 2.2.13 -> 2.2.14
Date: Tue, 15 Dec 2026 08:51:04 +0000
Message-ID: <602694.patch.4cddefcefa07@nixpkgs.nixlore.dev>
In-Reply-To: <602694@nixpkgs.nixlore.dev>
References: <602694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602694/commits/4cddefcefa07dc49d8a61a53ef3bbd9494b27b18
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/linuxmint/slick-greeter/compare/2.2.13...2.2.14
---
 pkgs/by-name/li/lightdm-slick-greeter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/lightdm-slick-greeter/package.nix b/pkgs/by-name/li/lightdm-slick-greeter/package.nix
index d0aeec0dd37a..90896a9b6c4a 100644
--- a/pkgs/by-name/li/lightdm-slick-greeter/package.nix
+++ b/pkgs/by-name/li/lightdm-slick-greeter/package.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lightdm-slick-greeter";
-  version = "2.2.13";
+  version = "2.2.14";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "slick-greeter";
     rev = finalAttrs.version;
-    hash = "sha256-/7ubmVHSCBJ2Ti0RUDg8R2u6Yne1iFaHaVnb1Zm/hVE=";
+    hash = "sha256-/Id+nxqgR2Jdfj63jut8Gsk8N2sNUv+m+ov0OxuxHww=";
   };
 
   nativeBuildInputs = [

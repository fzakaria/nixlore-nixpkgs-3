From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lightdm-slick-greeter: 2.2.14 -> 2.2.15
Date: Fri, 18 Dec 2026 08:54:01 +0000
Message-ID: <604106.patch.c542b35431e6@nixpkgs.nixlore.dev>
In-Reply-To: <604106@nixpkgs.nixlore.dev>
References: <604106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604106/commits/c542b35431e6811ace968c751985b17076526244
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/linuxmint/slick-greeter/compare/2.2.14...2.2.15
---
 pkgs/by-name/li/lightdm-slick-greeter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/lightdm-slick-greeter/package.nix b/pkgs/by-name/li/lightdm-slick-greeter/package.nix
index 90896a9b6c4a..c214dd99e1ae 100644
--- a/pkgs/by-name/li/lightdm-slick-greeter/package.nix
+++ b/pkgs/by-name/li/lightdm-slick-greeter/package.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lightdm-slick-greeter";
-  version = "2.2.14";
+  version = "2.2.15";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "slick-greeter";
     rev = finalAttrs.version;
-    hash = "sha256-/Id+nxqgR2Jdfj63jut8Gsk8N2sNUv+m+ov0OxuxHww=";
+    hash = "sha256-qMDBmaXFBm0JdmHl7S6wR7GxlDF0V9fAM0SlR7bjz4E=";
   };
 
   nativeBuildInputs = [

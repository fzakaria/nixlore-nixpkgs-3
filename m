From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omnictl: 1.14.2 -> 1.15.2
Date: Fri, 25 Dec 2026 20:10:23 +0000
Message-ID: <607360.patch.ffcbaa913524@nixpkgs.nixlore.dev>
In-Reply-To: <607360@nixpkgs.nixlore.dev>
References: <607360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607360/commits/ffcbaa913524c16c11262c34ce52e6fb3e56a7c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/omnictl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/om/omnictl/package.nix b/pkgs/by-name/om/omnictl/package.nix
index 7a1ad69d2cad..b21ee968a6cf 100644
--- a/pkgs/by-name/om/omnictl/package.nix
+++ b/pkgs/by-name/om/omnictl/package.nix
@@ -8,16 +8,16 @@
 
 buildGo127Module rec {
   pname = "omnictl";
-  version = "1.14.2";
+  version = "1.15.2";
 
   src = fetchFromGitHub {
     owner = "siderolabs";
     repo = "omni";
     rev = "v${version}";
-    hash = "sha256-yiTiJufsZpohowJ2yMyIRK3dHPpYXUuYAl42zbH+tPI=";
+    hash = "sha256-evaqNMTl9OIq2KztNddjTZBPAhyWt+Fgonc8hRfZ6vU=";
   };
 
-  vendorHash = "sha256-itb71Wygd+iRODSkMadN+3HznufnivRyMx79TPXZYSI=";
+  vendorHash = "sha256-mHDl1/5n+I2xi9fVx4pPuGMMooU+OuH/hrI5eG0eLQs=";
 
   ldflags = [
     "-s"

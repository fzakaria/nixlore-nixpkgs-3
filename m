From: "Charlotte Van Petegem" <charlotte@vanpetegem.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/57] xrdp: 0.10.7 -> 0.10.8
Date: Sat, 26 Dec 2026 21:42:12 +0000
Message-ID: <607782.patch.951e1074c507@nixpkgs.nixlore.dev>
In-Reply-To: <607782@nixpkgs.nixlore.dev>
References: <607782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607782/commits/951e1074c50735153f43b17a6864e27eeaf048b3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/neutrinolabs/xrdp/releases/tag/v0.10.8

(cherry picked from commit a0330ef96d8d44f4704b81972e8edd2355a00e20)
---
 pkgs/by-name/xr/xrdp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xr/xrdp/package.nix b/pkgs/by-name/xr/xrdp/package.nix
index d4359b519521..9c4821b23f4d 100644
--- a/pkgs/by-name/xr/xrdp/package.nix
+++ b/pkgs/by-name/xr/xrdp/package.nix
@@ -78,7 +78,7 @@ let
 
   xrdp = stdenv.mkDerivation rec {
     pname = "xrdp";
-    version = "0.10.7";
+    version = "0.10.8";
 
     src = applyPatches {
       inherit version;
@@ -89,7 +89,7 @@ let
         repo = "xrdp";
         rev = "v${version}";
         fetchSubmodules = true;
-        hash = "sha256-VL+Ds/wnBRtN/EoQ7mvFc6sAM1qEuRPVIQHWTNCeXA4=";
+        hash = "sha256-kjOqCTj4xmoR7K28F6tTe6zxw8J0Kulb2NjY+SVNwDY=";
       };
     };
 

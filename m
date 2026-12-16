From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xwayland: 24.1.15 -> 26.1.0
Date: Wed, 16 Dec 2026 14:56:28 +0000
Message-ID: <603229.patch.3f5b5f38caf9@nixpkgs.nixlore.dev>
In-Reply-To: <603229@nixpkgs.nixlore.dev>
References: <603229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603229/commits/3f5b5f38caf9f1ded2a3b6752df8b9d7e6be2d3f
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xw/xwayland/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xw/xwayland/package.nix b/pkgs/by-name/xw/xwayland/package.nix
index e308db447108..446d654f0059 100644
--- a/pkgs/by-name/xw/xwayland/package.nix
+++ b/pkgs/by-name/xw/xwayland/package.nix
@@ -56,11 +56,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xwayland";
-  version = "24.1.15";
+  version = "26.1.0";
 
   src = fetchurl {
     url = "mirror://xorg/individual/xserver/xwayland-${finalAttrs.version}.tar.xz";
-    hash = "sha256-cxG0vNoiz8GcuZaA6xw1z8HqiFmBMQY58EKf4pSMEi4=";
+    hash = "sha256-OuCMIB3X/NtrtPNKndpQJDGztBWfpffdxd14r0NEWFA=";
   };
 
   postPatch = ''

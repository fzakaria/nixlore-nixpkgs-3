From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/23] epiphany: 51.2 -> 51.3
Date: Tue, 29 Dec 2026 22:18:15 +0000
Message-ID: <609170.patch.6504ab8ada61@nixpkgs.nixlore.dev>
In-Reply-To: <609170@nixpkgs.nixlore.dev>
References: <609170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609170/commits/6504ab8ada61bd278fbf42315c4efe42a7522a12
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/epiphany/-/compare/51.2...51.3

(cherry picked from commit 87a8103809376af4fed7971fe0f8e864188d054a)
---
 pkgs/by-name/ep/epiphany/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ep/epiphany/package.nix b/pkgs/by-name/ep/epiphany/package.nix
index 4961bce40968..a8f2b3081660 100644
--- a/pkgs/by-name/ep/epiphany/package.nix
+++ b/pkgs/by-name/ep/epiphany/package.nix
@@ -40,11 +40,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "epiphany";
-  version = "51.2";
+  version = "51.3";
 
   src = fetchurl {
     url = "mirror://gnome/sources/epiphany/${lib.versions.major finalAttrs.version}/epiphany-${finalAttrs.version}.tar.xz";
-    hash = "sha256-5F2TSD1ivusms2s5/i+MtVEf/m3czH/t/1Wx48wKXDA=";
+    hash = "sha256-i49GA/BRwMvruj85TlQQ0skBH4DJzaFW2kDYAp4DCWQ=";
   };
 
   nativeBuildInputs = [

From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boringssl: 0.20261105.0 -> 0.20261208.0
Date: Sat, 19 Dec 2026 13:54:34 +0000
Message-ID: <604663.patch.3cafd3905883@nixpkgs.nixlore.dev>
In-Reply-To: <604663@nixpkgs.nixlore.dev>
References: <604663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604663/commits/3cafd3905883dc15156674ea276b812102d6ac01
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/google/boringssl/compare/0.20261105.0...0.20261208.0
---
 pkgs/by-name/bo/boringssl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bo/boringssl/package.nix b/pkgs/by-name/bo/boringssl/package.nix
index 1520cb9bddda..9f09d3d1469a 100644
--- a/pkgs/by-name/bo/boringssl/package.nix
+++ b/pkgs/by-name/bo/boringssl/package.nix
@@ -14,12 +14,12 @@
 # reference: https://boringssl.googlesource.com/boringssl/+/refs/tags/0.20250818.0/BUILDING.md
 stdenv.mkDerivation (finalAttrs: {
   pname = "boringssl";
-  version = "0.20261105.0";
+  version = "0.20261208.0";
 
   src = fetchgit {
     url = "https://boringssl.googlesource.com/boringssl";
     tag = finalAttrs.version;
-    hash = "sha256-/0V/4R4opWgHOA75IIEAXRFgzHu8QzmmuVrCj/WdJ/w=";
+    hash = "sha256-PHPqH1auzJmBs65CdxM3uwkCCz6vrPNx34/r4q5eRGI=";
   };
 
   patches = [

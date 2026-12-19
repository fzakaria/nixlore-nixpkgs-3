From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_the-foundation:_1.14.1_=E2=86=92_1.14.3?=
Date: Sat, 19 Dec 2026 08:25:43 +0000
Message-ID: <604571.patch.3c397baa67fc@nixpkgs.nixlore.dev>
In-Reply-To: <604571@nixpkgs.nixlore.dev>
References: <604571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604571/commits/3c397baa67fcd4cfaf2a07f3f8a5acc19cb599d9
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/the-foundation/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/th/the-foundation/package.nix b/pkgs/by-name/th/the-foundation/package.nix
index 830d0a093fe7..da19353ae79a 100644
--- a/pkgs/by-name/th/the-foundation/package.nix
+++ b/pkgs/by-name/th/the-foundation/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "the-foundation";
-  version = "1.14.1";
+  version = "1.14.3";
 
   src = fetchFromCodeberg {
     owner = "skyjake";
     repo = "the_Foundation";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8hnya1VDEAJjHpJyZIrfAmaRcABFClRgVP5s1GsdfcE=";
+    hash = "sha256-OST5c+ZaRDHDkx4L2dEPEUKmAOL62t+llseK3OD7XDk=";
   };
 
   nativeBuildInputs = [

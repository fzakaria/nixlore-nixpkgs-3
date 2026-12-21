From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] the-foundation: 1.14.1 -> 1.14.3
Date: Mon, 21 Dec 2026 01:05:25 +0000
Message-ID: <605295.patch.06b4d394cac3@nixpkgs.nixlore.dev>
In-Reply-To: <605295@nixpkgs.nixlore.dev>
References: <605295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605295/commits/06b4d394cac3fd79cf5f0f1581c6c622b995fad1
X-GitHub-Login: r-ryantm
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

From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/27] viskores: 1.1.1 -> 1.2.0
Date: Thu, 31 Dec 2026 01:46:27 +0000
Message-ID: <609675.patch.d1d13b493698@nixpkgs.nixlore.dev>
In-Reply-To: <609675@nixpkgs.nixlore.dev>
References: <609675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609675/commits/d1d13b49369877b9a649b924c72fd47c0f11fbbd
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231014627.lpRA7oyBDHBfKn1wF1Z4M3Sv1pGL4ILe3MryXyQMPms@z>

---
 pkgs/by-name/vi/viskores/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/viskores/package.nix b/pkgs/by-name/vi/viskores/package.nix
index 71bbfd4b8cd3..47076019720c 100644
--- a/pkgs/by-name/vi/viskores/package.nix
+++ b/pkgs/by-name/vi/viskores/package.nix
@@ -13,13 +13,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "viskores";
-  version = "1.1.1";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "viskores";
     repo = "viskores";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fD0L+offvoeYa2yuJ828VRa4GA9/PiyXmxrFAei7u2w=";
+    hash = "sha256-jssanmFezwf8INFlBWSZSyfCYXRpqndbStW804D9t+8=";
   };
 
   nativeBuildInputs = [

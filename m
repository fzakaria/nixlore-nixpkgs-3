From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miniupnpd: 2.3.12 -> 2.3.14
Date: Mon, 21 Dec 2026 03:36:08 +0000
Message-ID: <605329.patch.7088a55cb105@nixpkgs.nixlore.dev>
In-Reply-To: <605329@nixpkgs.nixlore.dev>
References: <605329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605329/commits/7088a55cb105c748f1ccc790c433a38d61df0d47
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/miniupnpd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/miniupnpd/package.nix b/pkgs/by-name/mi/miniupnpd/package.nix
index 73ba53b70839..8fab811f2bc8 100644
--- a/pkgs/by-name/mi/miniupnpd/package.nix
+++ b/pkgs/by-name/mi/miniupnpd/package.nix
@@ -48,11 +48,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "miniupnpd";
-  version = "2.3.12";
+  version = "2.3.14";
 
   src = fetchurl {
     url = "https://miniupnp.tuxfamily.org/files/miniupnpd-${finalAttrs.version}.tar.gz";
-    hash = "sha256-f+/mToohNSMLjshaba6JhS3p+XJlAUwoS7Qe2tq02JU=";
+    hash = "sha256-jxfGpKyQRN1Qx+N7QC2Lzr66AOYJe/p5Et4BSLLy194=";
   };
 
   buildInputs = [

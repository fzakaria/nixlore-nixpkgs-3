From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quantlib: 1.44 -> 1.44.1
Date: Tue, 22 Dec 2026 03:46:06 +0000
Message-ID: <605840.patch.ef3f5e4a96a5@nixpkgs.nixlore.dev>
In-Reply-To: <605840@nixpkgs.nixlore.dev>
References: <605840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605840/commits/ef3f5e4a96a594025ec79bb15a2e67b67de211fb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quantlib/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/quantlib/package.nix b/pkgs/by-name/qu/quantlib/package.nix
index 2d4a0df228ba..c20caf0a331b 100644
--- a/pkgs/by-name/qu/quantlib/package.nix
+++ b/pkgs/by-name/qu/quantlib/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "quantlib";
-  version = "1.44";
+  version = "1.44.1";
 
   outputs = [
     "out"
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "lballabio";
     repo = "QuantLib";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-cKGzThgJYGfiLPWshrQLNK89T8voG3ciSEAzFIHtPfs=";
+    hash = "sha256-RfvOrBf3IchAq4ctjHx3+wkxG8Oh1JUfx3OOBumdWMA=";
   };
 
   nativeBuildInputs = [ cmake ];

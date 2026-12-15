From: "Diego" <diego@strebel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnupg_25_experimental: 2.5.24 -> 2.5.25
Date: Tue, 15 Dec 2026 17:05:11 +0000
Message-ID: <602856.patch.d76e52d5f05c@nixpkgs.nixlore.dev>
In-Reply-To: <602856@nixpkgs.nixlore.dev>
References: <602856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602856/commits/d76e52d5f05cbfe1fb23f4173182b56a0d57aac9
X-GitHub-Login: dstremur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnupg_25_experimental/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gn/gnupg_25_experimental/package.nix b/pkgs/by-name/gn/gnupg_25_experimental/package.nix
index 5a6749ad76c2..6d76c3bdce42 100644
--- a/pkgs/by-name/gn/gnupg_25_experimental/package.nix
+++ b/pkgs/by-name/gn/gnupg_25_experimental/package.nix
@@ -40,11 +40,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnupg";
-  version = "2.5.24";
+  version = "2.5.25";
 
   src = fetchurl {
     url = "mirror://gnupg/gnupg/gnupg-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-vxSdAaK5/MDkWJuK6Gl9PVxVfqSO2Vo/pV3TsRh+YDk=";
+    hash = "sha256-y5L53UgV0iBmgqDrk+neyITPm86tN0rmp8qR358lAJE=";
   };
 
   strictDeps = true;
@@ -95,8 +95,8 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "freepg";
     repo = "gnupg";
     # using rev until source-2.5.24-freepg exists
-    rev = "6099406aeebbb1447a3232bf57a742debcbab3cb";
-    hash = "sha256-a1ABzDOtWImPZrtl4/XDDmshMT4dj4n9U46jlwTlJ5Q=";
+    rev = "dc69a0112eec57f285be27b18e93f29c941eeef1";
+    hash = "sha256-u/RHEK4gidCeVv+/U82kTMPeYTy18CixdVgaSkqDMI0=";
   };
 
   patches = [

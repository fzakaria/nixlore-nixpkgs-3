From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bark-wallet: 0.9.0 -> 0.9.3
Date: Sat, 02 Jan 2027 00:19:21 +0000
Message-ID: <610369.patch.6fcbf0f23486@nixpkgs.nixlore.dev>
In-Reply-To: <610369@nixpkgs.nixlore.dev>
References: <610369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610369/commits/6fcbf0f23486d17955cfc64517766dc3ee253f2d
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bark-wallet/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/bark-wallet/package.nix b/pkgs/by-name/ba/bark-wallet/package.nix
index 102b4ae21918..5dea47658a97 100644
--- a/pkgs/by-name/ba/bark-wallet/package.nix
+++ b/pkgs/by-name/ba/bark-wallet/package.nix
@@ -12,7 +12,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bark-wallet";
-  version = "0.9.0";
+  version = "0.9.3";
 
   __structuredAttrs = true;
 
@@ -20,10 +20,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ark-bitcoin";
     repo = "bark";
     tag = "bark-${finalAttrs.version}";
-    hash = "sha256-o+FEOcCKVFS4dvHPPOro9i7Vg2g3ZLhJ3BRWXvLL3e0=";
+    hash = "sha256-eXNDMRUCjhAxBF9/fPqOAfY4fFKgg7lRvNTL7Gf5nt4=";
   };
 
-  cargoHash = "sha256-3xvM+piQl0WA3OdlB2qIHrNFCM+YXGE+1LhmJMUQi8U=";
+  cargoHash = "sha256-S6gKpZOiwbuQ6ySWvA99bp1B5OTXl1ETrdVPs7V1vmA=";
 
   cargoBuildFlags = [
     "--package=bark-cli"

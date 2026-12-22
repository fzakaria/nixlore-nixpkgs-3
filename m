From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arma3-unix-launcher: 461 -> 468
Date: Tue, 22 Dec 2026 08:31:59 +0000
Message-ID: <605913.patch.d6f6348780a1@nixpkgs.nixlore.dev>
In-Reply-To: <605913@nixpkgs.nixlore.dev>
References: <605913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605913/commits/d6f6348780a166d49ad98dae1d0c423be076a7c4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arma3-unix-launcher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/arma3-unix-launcher/package.nix b/pkgs/by-name/ar/arma3-unix-launcher/package.nix
index c4845e32cc42..39651957635b 100644
--- a/pkgs/by-name/ar/arma3-unix-launcher/package.nix
+++ b/pkgs/by-name/ar/arma3-unix-launcher/package.nix
@@ -52,7 +52,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = if buildDayZLauncher then "dayz-linux-launcher" else "arma3-unix-launcher";
-  version = "461";
+  version = "468";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "muttleyxd";
     repo = "arma3-unix-launcher";
     tag = "commit-${finalAttrs.version}";
-    hash = "sha256-UUkB/AVSOUVd78n/jAk6txQV0RsM5v6VMF9pGK1T5BQ=";
+    hash = "sha256-5Z7eViba3vvu6DKKEDoMm3kKvfwXfTFLdE1gK6J64ts=";
   };
 
   patches = [

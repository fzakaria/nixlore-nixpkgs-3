From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taze: 21.3.0 -> 21.4.0
Date: Mon, 28 Dec 2026 19:23:39 +0000
Message-ID: <608623.patch.7edf7a25233b@nixpkgs.nixlore.dev>
In-Reply-To: <608623@nixpkgs.nixlore.dev>
References: <608623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608623/commits/7edf7a25233b6920986e13b5300dddf4bd46499a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taze/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/taze/package.nix b/pkgs/by-name/ta/taze/package.nix
index 79f6d9f1b782..968e0d484dec 100644
--- a/pkgs/by-name/ta/taze/package.nix
+++ b/pkgs/by-name/ta/taze/package.nix
@@ -12,20 +12,20 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "taze";
-  version = "21.3.0";
+  version = "21.4.0";
 
   src = fetchFromGitHub {
     owner = "made-in-common";
     repo = "taze";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZKA1b8r/THz+0+TZ31oT11gq9JryB7yM0KT6zu3umQQ=";
+    hash = "sha256-IYKlYlKIzVT2WtNa7ZSjTF1lS5sw9VbvO25tRCmvjS8=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_11;
     fetcherVersion = 4;
-    hash = "sha256-aML7uHmW3JWYkCaZnQV1OnVWiueQZ3ilT9KH6l6vGJA=";
+    hash = "sha256-rTafFPiY8aG5x4vdxxwzf/dW1gHEm1DGR53enIuMrRM=";
   };
 
   nativeBuildInputs = [

From: "Sam Estep" <sam@samestep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/80] nix-index-unwrapped: 0.1.11 -> 0.1.12
Date: Wed, 16 Dec 2026 21:29:42 +0000
Message-ID: <603416.patch.41dbf2c22160@nixpkgs.nixlore.dev>
In-Reply-To: <603416@nixpkgs.nixlore.dev>
References: <603416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603416/commits/41dbf2c22160f29097fcd172a172e37590d15c09
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex:gpt-6.2-sol
---
 pkgs/by-name/ni/nix-index-unwrapped/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nix-index-unwrapped/package.nix b/pkgs/by-name/ni/nix-index-unwrapped/package.nix
index d17784ddf517..fcd4ee532de7 100644
--- a/pkgs/by-name/ni/nix-index-unwrapped/package.nix
+++ b/pkgs/by-name/ni/nix-index-unwrapped/package.nix
@@ -11,7 +11,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nix-index";
-  version = "0.1.11";
+  version = "0.1.12";
 
   __structuredAttrs = true;
 
@@ -19,10 +19,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "NixOS";
     repo = "nix-index";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yl/acohrgP0C5w4eozNcWcpCGhmMMjFbzgHsKwXKw00=";
+    hash = "sha256-PlKiItMXd3vvJ+cJ++qkv1x+/NLnJOfL8I6TiVue0eM=";
   };
 
-  cargoHash = "sha256-EJbNptLskphe+xfI8oQ0DVUx6y4dO52eeuPiG6FSQbI=";
+  cargoHash = "sha256-5dc7AazqAnI0wwLTUS5slAP45cwJQMSVRYg6SBlnOao=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
